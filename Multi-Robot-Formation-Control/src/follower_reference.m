function r = follower_reference(x,L)

r = x(1:2)-L*[
    cos(x(3));
    sin(x(3))
];

end
