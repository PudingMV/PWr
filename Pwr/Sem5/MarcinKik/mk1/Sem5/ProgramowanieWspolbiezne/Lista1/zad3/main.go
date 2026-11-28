package main

import (
	"fmt"
	"math"
	"math/rand"
	"sync"
	"time"
	"unicode"
)

const (
	nrOfTravelers = 15
	minSteps      = 10
	maxSteps      = 100
	boardWidth    = 15
	boardHeight   = 15
)

const (
	minDelay = 10 * time.Millisecond
	maxDelay = 50 * time.Millisecond
)

const timeoutModerator = 8

var moveTimeout = maxDelay * nrOfTravelers * timeoutModerator

const seedRange = 1.0e6 // like Random_Seeds.Seed_Range in Ada

type Position struct {
	X int
	Y int
}

type Trace struct {
	TimeStamp float64
	ID        int
	X         int
	Y         int
	Symbol    rune
}

var startTime time.Time

// custom mod: board with channels

var board [boardWidth][boardHeight]chan struct{}

func initBoard() {
	for i := 0; i < boardWidth; i++ {
		for j := 0; j < boardHeight; j++ {
			board[i][j] = make(chan struct{}, 1)
			board[i][j] <- struct{}{}
		}
	}
}

func moveUp(pos *Position) {
	pos.Y = (pos.Y - 1 + boardHeight) % boardHeight
}

func moveDown(pos *Position) {
	pos.Y = (pos.Y + 1) % boardHeight
}

func moveLeft(pos *Position) {
	pos.X = (pos.X - 1 + boardWidth) % boardWidth
}

func moveRight(pos *Position) {
	pos.X = (pos.X + 1) % boardWidth
}

func makeSeeds(size int) []int {
	seeds := make([]int, size)
	gg := rand.New(rand.NewSource(time.Now().UnixNano()))
	for i := range seeds {
		seeds[i] = int(seedRange * gg.Float64())
	}
	return seeds
}

func printTrace(t Trace) {
	fmt.Printf("%f %d %d %d %c\n", t.TimeStamp, t.ID, t.X, t.Y, t.Symbol)
}

func printTraces(traces []Trace) {
	for i := 0; i < len(traces); i++ {
		printTrace(traces[i])
	}
}

func printerLoop(reports <-chan []Trace) {
	for i := 0; i < nrOfTravelers; i++ {
		traces := <-reports
		printTraces(traces)
	}
}

// custom mod: pick a neighbour without moving
func chooseTarget(rng *rand.Rand, pos Position) Position {
	target := pos
	switch int(math.Floor(4.0 * rng.Float64())) {
	case 0:
		moveUp(&target)
	case 1:
		moveDown(&target)
	case 2:
		moveLeft(&target)
	case 3:
		moveRight(&target)
	}
	return target
}

// custom mod: try to move to the target, return true if successful
func tryMove(pos *Position, target Position, symbol *rune) bool {
	fromX, fromY := pos.X, pos.Y
	select {
	case <-board[target.X][target.Y]:
		board[fromX][fromY] <- struct{}{}
		*pos = target
		return true
	case <-time.After(moveTimeout):
		*symbol = unicode.ToLower(*symbol)
		return false
	}
}

func runTraveler(id int, seed int, symbol rune, reports chan<- []Trace, wg *sync.WaitGroup) {
	defer wg.Done()

	rng := rand.New(rand.NewSource(int64(seed)))

	var pos Position
	claim:
	for {
		pos = Position{X: rng.Intn(boardWidth), Y: rng.Intn(boardHeight)}
		select {
		case <-board[pos.X][pos.Y]:
			break claim
		default:
		}
	}

	traces := make([]Trace, 0, maxSteps+2)

	now := func() float64 {
		return time.Since(startTime).Seconds()
	}

	traces = append(traces, Trace{
		TimeStamp: now(),
		ID:        id,
		X:         pos.X,
		Y:         pos.Y,
		Symbol:    symbol,
	})

	nrOfSteps := minSteps + int(float64(maxSteps-minSteps)*rng.Float64())

	// custom mod: main loop with choosing before moving
	for step := 0; step <= nrOfSteps; step++ {
		delay := minDelay + time.Duration(rng.Float64()*float64(maxDelay-minDelay))
		time.Sleep(delay)

		if !tryMove(&pos, chooseTarget(rng, pos), &symbol) {
			traces = append(traces, Trace{
				TimeStamp: now(),
				ID:        id,
				X:         pos.X,
				Y:         pos.Y,
				Symbol:    symbol,
			})
			reports <- traces
			return
		}

		traces = append(traces, Trace{
			TimeStamp: now(),
			ID:        id,
			X:         pos.X,
			Y:         pos.Y,
			Symbol:    symbol,
		})
	}

	reports <- traces
}

func main() {
	startTime = time.Now()

	initBoard()

	seeds := makeSeeds(nrOfTravelers)

	fmt.Println("-1", nrOfTravelers, boardWidth, boardHeight)

	reports := make(chan []Trace)
	go printerLoop(reports)

	var wg sync.WaitGroup
	wg.Add(nrOfTravelers)

	symbol := 'A'
	for id := 0; id < nrOfTravelers; id++ {
		go runTraveler(id, seeds[id], symbol, reports, &wg)
		symbol++
	}

	wg.Wait()
}