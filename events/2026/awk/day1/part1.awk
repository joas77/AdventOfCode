BEGIN { 
    dial=50
    zeroCounts = 0
}
{
    direction = substr($1, 1, 1)
    rotations = substr($1, 2)
    dial = rotateDial(dial, rotations, direction)
    if (dial == 0) {
        print $0 " new position = ", dial, "*"
        zeroCounts++
    }
    else {
        print $0 " new position = ", dial
    }
}

END { print "--------------\nactual password: ", zeroCounts }

# rotates dial and returns end position
function rotateDial(start, rotations, direction)
{
    position = start
    if (direction == "R") return rotateRight(start, rotations)
    else return rotateLeft(start, rotations)
}

function rotateRight(start, rotations)
{
    return (start  + rotations) % 100
}

function rotateLeft(start, rotations)
{ return (\
    ((start - rotations) % 100) + 100 \
    ) % 100
}
