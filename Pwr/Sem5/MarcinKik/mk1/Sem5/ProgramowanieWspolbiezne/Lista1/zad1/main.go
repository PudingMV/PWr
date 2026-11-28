package main

import (
	"fmt"
	"math"
	"math/rand"
	"sync"
	"time"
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

func runTraveler(id int, seed int, symbol rune, reports chan<- []Trace, wg *sync.WaitGroup) {
	defer wg.Done()

	rng := rand.New(rand.NewSource(int64(seed)))

	pos := Position{
		X: rng.Intn(boardWidth),
		Y: rng.Intn(boardHeight),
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

	for step := 0; step <= nrOfSteps; step++ {
		delay := minDelay + time.Duration(rng.Float64()*float64(maxDelay-minDelay))
		time.Sleep(delay)

		switch int(math.Floor(4.0 * rng.Float64())) {
		case 0:
			moveUp(&pos)
		case 1:
			moveDown(&pos)
		case 2:
			moveLeft(&pos)
		case 3:
			moveRight(&pos)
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