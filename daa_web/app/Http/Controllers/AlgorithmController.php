<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class AlgorithmController extends Controller
{
    /**
     * DAA Project: Dijkstra's Algorithm implementation
     * This calculates the 'Optimal Path' from a Beginner to 
     * the 'Golden Age' revival.
     */
    public function findPath()
    {
        // 1. Define the Knowledge Graph (Nodes & Weights)
        // Weight represents 'Difficulty' or 'Time' (lower is better/more efficient)
        $graph = [
            'Beginner' => ['Awareness' => 2, 'Basic_Deen' => 5],
            'Awareness' => ['Education' => 1, 'Public_Speaking' => 4],
            'Basic_Deen' => ['Education' => 8],
            'Education' => ['Golden_Age' => 3],
            'Public_Speaking' => ['Golden_Age' => 6],
            'Golden_Age' => []
        ];

        $source = 'Beginner';
        $target = 'Golden_Age';

        // 2. Initialize Dijkstra Data Structures
        $distances = [];
        $previous = [];
        $unvisited = [];

        foreach ($graph as $node => $neighbors) {
            $distances[$node] = INF; // Unknown distance from source to node
            $previous[$node] = null; // Predecessor node in optimal path
            $unvisited[$node] = $node;
        }

        $distances[$source] = 0;

        // 3. The Algorithm (Greedy Search)
        while (!empty($unvisited)) {
            // Find unvisited node with the smallest distance
            $minNode = null;
            foreach ($unvisited as $node) {
                if ($minNode === null || $distances[$node] < $distances[$minNode]) {
                    $minNode = $node;
                }
            }

            if ($distances[$minNode] === INF || $minNode === $target) break;

            unset($unvisited[$minNode]);

            foreach ($graph[$minNode] as $neighbor => $weight) {
                $alt = $distances[$minNode] + $weight;
                if ($alt < $distances[$neighbor]) {
                    $distances[$neighbor] = $alt;
                    $previous[$neighbor] = $minNode;
                }
            }
        }

        // 4. Return results for the Flutter App
        return response()->json([
            'status' => 'Success',
            'mission' => 'Iqamat-e-Deen through Optimized Learning',
            'algorithm_used' => "Dijkstra's Shortest Path",
            'complexity' => 'O(V^2)',
            'shortest_distance' => $distances[$target],
            'author' => 'Muhammad - COMSATS Wah'
        ]);
    }
}