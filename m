Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0A3606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 12:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kUZolv3G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 75C3340667;
	Mon,  7 Dec 2026 12:54:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sn6cfDHASTwl; Mon,  7 Dec 2026 12:54:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1E3FE40652
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796648042;
	b=VSZa0EM3+IGW46e2wNIcwTWcUD+p+TwzIFXB+zNQC+tBLDD39k/u6D+yjbK51nWK82Ru
	 NDRFM4TW4AJLj2tYseSP0yuasoAtDVTgqb/p8xNkdxmtRoOvtac0ET6jUXgN8uVcosaQP
	 W5vDRkBKs/p4KoJYno6KmLMGn+p8r9QHpwC6n1DuTzRQTTR26Fm1A8jPvyn33LpjMx+xi
	 iFQ8S/7Bq0siWe31r1Gu23qvVIJniyHd6iS1i9bZOt6V4XfNcl1Y9FFHn+tXmc+6pLZ4a
	 GA8LmLfGNgoZqtcCSl/BB0F7E5+PHCnUHAoy5syZXJdFTqrmwXxliqASnWAb41mXfsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796648042;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=o7xFB96YRo9beeoReW9SJEzkp8QTi9ThFTayCCTRThY=;
	b=Yr82hGc3T6QsWQ4j+TUnS2ez0SSF4f4o3us2b5zPglV7m0y2nauTApfLlxMC5+bA8GIn
	 WhByuHnb48hAlnkWlRmVvN602SNbXc/dfv2vbCTs35noyyKYimGVSgQuWBEfLXmJfdbaD
	 5oxNRX6orE5ECvli7mkHv5/8Q8abdw8tlq06ojTys96L3QsHubEizN8RyGLrWZVLVulFl
	 uxXvqluB+zNrgwY03NRWNiVZ9zVZMKWpn1+q4yWEdZCBHTP0MLlPjy0dkewuXW/+9YO7i
	 PJq3ScN5KP8zaYe/BzP0fMJOvHJKRBWtiah905uGkYoJs1orh5YzcX0ohHV4oIrdGyw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796648042;
	bh=o7xFB96YRo9beeoReW9SJEzkp8QTi9ThFTayCCTRThY=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=kUZolv3Gn2Z9e0vWtppPlCTOEwv5TQYWSLa4KR4jj35AbV6zoUbDncIjWGM17iyZW
	 9neEx0G5m92KMM3wxYF1bIk4QEWqTwL2dDaSm9RAinGHQUDOdJPRilcPL0X8+kLo6v
	 /u0yMhXjauTOXEn7rSaC6LB/GDlhBOuK7aAFn87DCt4s+JtTVPZx+IkVfterYMSMSP
	 pK0lI/7gSrmbEVTky2MxnpNjS7x4+9aHEDcYQrgFQftkfvrYiCJTOd9brEJY5BEN/M
	 Ni13nLNam2SlWcj6hlcfJcOMyrs4ZMDfuf8fnlhoztRl4zKyGbd9qg7yvJ5ENQC0p8
	 P3QF/BLMrwiJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1E3FE40652;
	Mon,  7 Dec 2026 12:54:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CF4812FF
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 12:54:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C036C80F39
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 12:54:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YGf2xspuQueS for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 12:53:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7FF6080D01
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7FF6080D01
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 12:53:55 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796648034; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:h2qiVqUCddThFJXtWro/r5h7jd3X
 Fk7XTBd2UzvER8CLnQ5l8WWgpUywzODjrMsTv04JWMAdp0srCNk+tfag2H7UpQfla3cIZ/exxMG
 QLVwaZroeIuyME8ZffsNsqiy5z9Wlx9NanOLmillrmY/l2fkNRfaynTuk8axoEac+80T5umhjpu
 LNcEE1YA55WlB+z1oisAMIKdETBg1MR+qo2tkyEBlJsrSHYifVgJmi666DhTayoBSOCmrVc7vBw
 nz5rL8Moc8iZaJG4qxH41bymLBcKiVWlw65d7/E0tfF5U5ZzaXQBHeCwjTde0Dlq8r8XSfYINPV
 bPsVrD+dHncPtQ==;
Message-Instance: m=1; h=sha256: uwVKmFi+aeRGr9UHXKQSmRkP9kC+05Eb/a0e/307rh4=:
 L6hoyzSAWLN0pl/BFhu3nFMaPNIpYlDoaGmCTRy1t5Y=, sha512:
 hMmK1bxrp3ZAJT9IIXw3ze2qb7s8z+BmaZpPMCiDLq9OI8RzwywYgmB2k99IpkaUjwemBdcmNS8rzZ+naEh56A==:
 9yCL72pYZz9rACtg5Aeimhew0cIQTLi86GFQCXNGbYVuPo1HXSIuvN3jgFRFqJ1j3WjkbnNBsRspmuFumEvbAA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N4zAs-1yYwKr3oTk-00tVMk; Mon, 07
 Dec 2026 13:53:54 +0100
Message-ID: <93908291-19c6-45da-82ac-aba9194ea087@gmx.de>
Date: Mon, 7 Dec 2026 13:53:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Francois Perrad <francois.perrad.86@gmail.com>,
 Buildroot ML <buildroot@buildroot.org>
References: <20261207080358.273006-1-francois.perrad.86@gmail.com>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261207080358.273006-1-francois.perrad.86@gmail.com>
X-Provags-ID: V03:K1:lG3ZHneZHTUAkayt0Zxii7yktYYm9C2uPGaegbbPW/buiYLGlG6
 MwYZztaJ8DhcoVX64sfR+Jg/AdRGei1gfu3kI45VrdTzpuC8vSdTH3IAApif8IUYsY45onH
 8dpfono+Fn+sWLo8Mm7ITFJAKxZI1/yschsjnDi1e5nSYzAcoiBX1DnyMG1iXxZ6VvUMKd2
 e0AKUQ/FpwAJKMwjXWY/w==
UI-OutboundReport: notjunk:1;M01:P0:kLBsnKmxL+I=;qmmJyuPVHKa/2dLrUjokJWYW1r7
 5MuvVyV+t6u7rXnstRnwHCYkn7IZzH3JnHMevKAX5Ot6vtMkIYbLYPeyu6yCMRG8tjh1sECDG
 PDNOzWtemvdkTgNk+46fsqJmdUnCBigIxCUsDkFlumtOxOVyIA6ILI/B8NuIELOZZv7q1lYRo
 xNSvfvX4Ye4GtAAgPtj57kS+8kMzeekWQGobVskdtc0SNCrvmkcLaqi5+nFVQ9enkufQOZ202
 FjfmgH1i7ZILPuwRg1tSr2qTIJg+Iaqm324X5axIjWEwhFWMHhZfKotw9NH0X7xWsx5nB4g3F
 mo2rxgQZc5N2XN5mY/XLE0QmW7x2/0Wm2TIDjySydduv+zagEWbLeN4/n0RDiWHsZ47EyFxwY
 n5NPEfKC45NWpJqpybf/JD/cA3Neljbx3nWesLZXqhMRL1/XX6lXlWdrfJ7PM6gBt7SJcUBpA
 0/87uwUMbEcnUO3Cgww0UMmBCCbPolelhBlyl89q8H7Wh++h//jZhbkuXWTlIrvV1wBZG7yl8
 o7mpONJguOxv6+UxoBd90Cy/tU9Pb56YNGf/YdNOK3+vhYbAX/w+7aCiFa6Gn4dsb5XG5LuxX
 6O23js6hLeRhvnWmFHGcHnmEzh9VkadCqtOL8Y2y6QWWTBvzrzxdU6R36UxPsNULNuJMSaUO6
 iANsln5YPV/g0VW/UhHtJJJi2hRavHMBXK1Vw4aY6hDxW+vbS8Efejb3TUdbxGm0RseHf3MzE
 jwm6YHc/8wbBPVHv1UNoPCG2O8wU4DRtZG5933Qn2YltZbqf0zZfWVIQ8YVRMmMR7wpl7y+/e
 xgehCGkmUaHMcz2LrsmiA1YdBMPLIY7OCLhNEvz8O/Arkda9ezsM9RzGuw1XOcDJyon3iAN5o
 cqamGSbX8AqAMvrJEAGczHeq+ySjAu2oJWoySruoQqxhH2/DQN0p/e3SDuroZMk6xzy9f/TmA
 g6Vf4GC+Eg001hiSpG6FsseRW69B48RruYrDAMzKriiuXTCMPZsMX+wTb7crzxKh4jWOrrrlR
 HD4668hq+McG5fPxVkH1vyv/ybp45pLT0Pd8yv4iIJTcTKWDsM0wdFHNrqcmjzXPfmNcLAleF
 iUEcber5hbxIS647Y1QJs/iYaAyVY/XtxcdKpmVFkW3iQzjAwijcAuidzFbiM7r9tjEL2a73w
 w6R9wgG2zyafSAERG3OhwIAg+qZ+c3H/j4pVFVxSxf5qxc4N34eHEyE4WQ7ymja1z1Nr6kxuB
 6vvmo/GmSBm28mdDhWqBYRp1MOsWIA+uszwYNXzSAVh257qh1aDB6jD7p1R9WgoVsKSz2/xgF
 UW+Esh2tQJxQ0PxtPP5jxYLJUCuCsWIsV99pyYxB2/meK12+PmPwRbQ1/KYDFIJsp9hvCu4FT
 fJJZPlCasm0OKkmi9WWXQRteXw9vYI4bS5SCJRYxAi4dXO9oOJ8Gyeg5c0CVF7pExJOQursv1
 QCCKeUKTS6LjQlpq0cVh9p0rLXr4EOHSzPndUHkaIWODSjXSYMwg6EBqcOwtkhZxOYVBpn1xD
 DyI7OX24pHLC1AW44ZlXqvucejPcV2Mg8pf+w/V4tsWuMUiFQc9S3gDiNSM5J9NDRVDotH9ME
 qGtZXkIjbZUwhj5UIMXy4aljwFN9ZZebONQOU0t8LK2VgspaL/B2N+/gEb59ie8M1QAoVJME3
 d2s893jVcOMmdISRFq9jLAIUniDj3IPTmJRORdvqU6CYWxWMUIZe1k/H6LLuCsqSSCEtmJJoY
 69MkawQ+ns6D3faGZDfMSPorzo3S3JS/LFdD8Zz7+l7449YgiGDltQda36acWATc2mHBqLG0k
 rRsXXomgYbUe8r3Cx15LdB8JUsXiTjpYt1RsaJVYu0yd8t9UTlPBK/xNRMJmu4gceK6IKr8PY
 QJyuW6ANzsMiv1XHffMTnPa5G3kqcAlUAlF6Ojg/9MmOBQ/iu9w1xO1OnKcfnp9dBFre2YnGB
 PQNhujjhc22CpcUsljwJderOklvvGcvHu0U3Ns8YRskhWpk/zp+Z3xdHimdKFG5vmDaUs1dzL
 rgVczZxQPANnzO6BO18imRkVI4IvI5JEJHtzoMTbJvNEAsgkgJY0Fi7C70RRKHwLvzEGCzhSD
 CP6uhup2kjVPz30Z3GJW7N0oFBZEZFXHAkg44vUSi9qcvjXracNqs5JrTeW10I53zkbiBgeSa
 5ssgvJBRunHO6rkvXo0PoeKrJNNm+CRe31ZiATqEWstx7S5CUvNdy26jLh47H+4xcWGmyk8Am
 DeEIyUGGT9iW5qg/uuvHebgKZUkZSgKrFIoyBqNodwRZv6hG0QTfoxRkJeXDnUVmWVxcicV3g
 xk6ulVaP9vcr6YVO0T43DtFu9D3mUdt8a5nWLNy0gipqafKiEJR0NiyNx3CcCgWBT85yeEZCM
 738eGxpzlL6nVIBFWpa+6GXK6SjOGrQ+ZVgPOIUQWHFDEt7GsBAEv6jIDRVVnr68M7vPK6LiU
 EaTtpWk0TNXFIoG64TOJPvBZYMOMfF7IPxF0AmXVGwpKXyUmiRymJmLrmenjRdVqOPLLaystg
 SakUYRqGdTx1Eqh0BRTB6f7HQAOd0C4tgvRVGwXVxIh0D0lbfUPqFpk7UHZFQoaWY6jxOE0lC
 mnNwHiqyHUhifzAk1TmlX2Kb8JxJ1bjUJQFUk0ZkyZ61CP4o/gFP8S+awVcFA7On+Znhq9eCh
 HNlScTU0Te+3OId3UFScnLirkMWl8JqfveCPo98FZOEisC5DGEaMsaamK/ogJyfIrfP+bWz2x
 EdRwR/BHYMy5BZwdJYTmlwoPxtw3UI1WgwTMO4EEr5WtFBvOKhAl1pTS8LnyD+TVnpOb36/ws
 Wt8dUVODey81PwSW/5ArCH7tFz6qgPbOrU99Hs96Y4wUKeoEXh7Kh117JqncG4tAzT5bFDrlp
 oAjGk5/pak9K7yxkv+cEI0FQcb5O4b6DQxQ/hBmaXSxZnWl4Euz8jhY8jy5z9RxWJGq8gKYgb
 BHqWlOvhxV97EaL2Ptl5STchCbWTevQSLKutPqwI8RQVA2/0KviIKmi2ufkY8juaFRR3rLyW9
 pIE5DTo/gMXxwwex8ABpRCMnFv68GPizlKF/Lz26WzfaBdv+FIE1kCx6psPoiqtn+D2N0C9u6
 UoQiPe6lul+TRd+EY3+3BaH2dItOFVkZJrmgbPa1IUs9IYE+VV75zfmJr3Ytb9IuVzUSURZcE
 gWCw+W/6RIR1+ClA/WjJWC57Bv3QCpO8sypbcDtLpJlj5qLpkExvj2u1nwPKqdyeLFnzd4DgP
 SOB5d0lsVPMtvDKvkFCqmZNlNR6Qe+M5zCMwmV/vX9IfqVAwKO5tkyD67L/zygqpD1XW/xARL
 u+h8kPri3k+819uWIhB0SzxjzLB4IobdtniOTGHDo0tuIA/M29RzzG97o1iUUtpu1gC3lfZU1
 pwLN9bU7B/jTm7gLRfiT5HksqvC3dyK0SRfQL9pd6H11QZaLDjnlZhnYktZ2tAVxnlk6uKWrL
 BPeWvg9i3yTQZQ0Www/BckiwAC9anc4xGe2x9AQR4Ma/8Uua8PSwlNoG2Qw9wgd7Lrk2jxawW
 D6C6vPp4EeXelQkIWzVLt5pPrz8puhh1TqiCzC3o7Kx351nvlNZ0PAhMmn9eVF5bYvaB9P69r
 3ZayywkA6MpFmgLRaTlAQZBkb5J/g/F8vM4r06LtY9X+xr0/Q6XaOIcpEXhBDhqFSZwndrmQ+
 gLp5hoZ1xsbHPFQB+kzcQ1XkAV6Bj8BpWtZs31znmvGL2/Gcmu2v3CRSdnUIud9aNtJp6BsNa
 Xaq44QtnRoiZCPvM0aZQjamktoWWPunVUqz56PfB/4bov0PpO4ElbfAhP9Gr0RG6tOW/X6LMt
 aGJ/7RHX65L2VXurMmB+Ph3ytp0qnecs7V1vJc5MfzBYPWZ7RqhkKH0Z1GjEf9q0O2iyLQ9xj
 RiVHtexN/4WqbUszngI2r3k1nJHg5kmYzeeO1ZIZaQ1vjdq2tIEZKc7WHbR2HsNx/g3LPyK4O
 WHnPZEnk0bdy4Iih4yLIY7L2m0tp2o0RXcEkpgf/asFA5tZZT7DJQesvzcyVNeKXMOOKx51e1
 kdGIcg8IVSaa5hJ8G68xEUfZjPEE2Ct9GHHCAQKzhfKhlliGHNYPx7HMoP+zgO3tuF5zwJX5k
 TeAUnsipukDZK1hcOuAUIie4LU4xuCQxbj2zcH7pSqEdkBjv2oeH/Em0eKz9C0TBkG9aX4taB
 rn9IPU5Z3yvh8BXaG+DGXXZVzFy1hN7RZXxtP6l95daGc5gZBlomL+ZaaEsl4KE0eFTWjg+g6
 yGcymtLOy5Jzxcslht5rQCE5/JGlheWk+i7FwIVDjdBdjetxg8NCr3GtTaNQkjRJPFO5DPMw6
 qNBlLpQV9fYFrJc1xfWq9SZeabrFTJ0KdoVIeqEjjpwPL2kg6R2LhaJIsRTjgkzJYJDRo2iXC
 hH8OOPE94DkRRc1pKeG2OqrtbgKPStnIqYvpVhOJiPr9FT8VjJ8hVdNSRYKQ6WYa74qajQhy9
 f7+p3rK8xrL80cX/lXtm3BzOfmqJRQDeZPPyu2Zn73D4+xv/vlMFF0JonILD4fetifXLg/5NT
 65HjxtjT6E5A+SjhptBSuiIZ7RJi04jjIEwYR851X4ddz3VCaRa2EyixFVkvRAunO04Mjjzyg
 5kgLM2TSAfLYCmjLJFi97TWn24tlEnVRny24wiGseitIfTkx2Ja7N/DjJRD/3cwkjCIvnaSSh
 MjD8ntDQ4XrlP+kOnuNzjluLpTzue6Ouv5/RN+wqVHZPyaIJNTGk8rrX8VvpayV9Yrz3AlxzA
 8mE9gQe3sRcWomjBinVdKXmq7of5iou/SjzOEECMIcGGMCOVAdy4u7K/e3fQuBuUVhZN/cAHH
 i5PR5e9je7I/553EtI0wSUwGW/yUaWazp6NK/JpbgLcvYTc1umxkOIqS9Fo5Y1gs8G9vMq9gJ
 eSyj/9kkoYu9il8U72AXgwSGVD4gd1xbI/ByymOcCozT5XPe8AEJ3+0nCKOg+tMunx1gWfuCr
 Iz2tGiSFn5CzkAWtBOepH5wbBJ1EQYJXR0tE+8MLVuk0ug/zJWhGGpR8rsvJOjqyOmWcfWBHV
 P1Fof49buI+kISzNG7gy+/AihL9Ia2LLuJz67f4bmSDe+or4KrhH+Kj2bUhgtxT2ONKVUEuZT
 vJH+Js65bMLVEKu/c94gxo/PB2Rwnj8yAhDDcEpCoii0SGa8msx2OJp6r3oZY/OHKyvO8UAOO
 XwMOSDK+MT+ulf0hTK3PM+0pnQ4vWvNCrO4KUa9azFZ9pgoVT7WBPMvTP02k99HWXXXPILJaq
 aRs6WnAMdYHYCd3u6Ff/5glY0vydExlWypmPmyPMSRdEho08a5EvT11qFmHARB8r6zF5YncCx
 4iD3r+ZD/CEz9kjQ8zelqTU6Bg4ajNkA7vcmQF80kgGkwihZQsQv1N9UyJIyzHCdR6HqbpAg/
 V01fulmcPJR89cMlL4ee3yYcekkOLZPN2mSIamMlsmbwuM8Bbw3AvmkRsQTjJi5cfsc+vS/6/
 saETJfejGFNiXfzG5AAZIJI0WWP/M7CAddaOP+iz69w1To70iR2IcwQSZLc7IPIqmqckn7Dum
 brfMZcCJ+m65+TKdWhRIKtDure0+lyjpAH5V8lzx0z7ontR72AUJrNAm6DS8UaX+a+PfgDjQG
 mtNb3Ez6Mox/1tBEjwZQbtPpUZNMbdqv2WrR3nkHBteAQ2mleQGjd8qjgZ9lo+4GrNTp0A+yS
 TgpgDIfFR5s0Z+C4zQJO3jdALEKQWVcodp0/DIJ5jCh6wcCzjVI2hJh+ghk5KAp9Y67CbwKrr
 X0TWc+uNcXA51wzzBGXqZSwNhxGggUkB/GYxmwA7/YW2EH8ku+BgMQAIplEdqyrzNCkP5xWD5
 Yrk3hosCl77jKcN1cOkrxbkUtmSqMdU/iF/isyHzaHU1XkrJGfaGCE4sX+xvP685u4FFk37Ej
 R8300eKFsg6rQ5Db0A9LApMgZ9PSyDhjsSku6Mzw2JieOeBn8beynLG0HYvEHqvaFs4RS2MGf
 i2XoY8H1IcdOe78TddYFBq/a097VCqnObHw7Dw49GheCYa/OrVw7d2vAdDXwNSSaqgZF339OB
 C2/fLJY22UFBrr/kpnpukY7pthUdKilhs0ecZ1Vg4C9oexvc6GAARoUgRvLwg6s3aeVRm7pNN
 k+uwtwt0bN0RZmlvLLV+PzevZaIn6LAhZbRFJqe43yAHylsJy/vCgypJDWx1+MCafSrBzaFXv
 fPRy2NydbdJu7spkW1wPJqNrajoOfZV1TwjmP6LJZTba7k1K3blf7GBU/igXelX3KXdQ2jPiU
 WYD8HuSZ+9tmlX3aFeXNqIlZ10LUk7wZC7z4hXp77Nx8yQZ4nYA893NB0Kxrjvvh4+l7GQXgD
 /gSGQvlb7qmocyHT3QG7TGMtD4hgYlc/WBU+EWTjYRXdoLXUUBwxBuj2kBU8hJuTub3wrIn0C
 CLWdmXgNu7jQXDOm5UH2Al3yucp6tQUWfkWsUK7klsAiImpTgPbRY9htemfaeW8RFhma5/wZt
 CQ61nH+s61ZMDxTV2tn0XdlnTgSm/a7M8dUhPX7MvVh39h5SHLpGkcXivJcxbUCZ+UKEYqqnl
 CSGlDMRXBVRTKJhQWfh24ObmYBNoMZ90MBkWlOkYlvURcHHckLtuk48gTplnPVmZuLkSoC3Jk
 flydIrNm+Twhbnx89xr+AJ1FwJoy9H6ZJPwiStu74SPfucwt4pYgrE1NwwnHOGV6OeYNJNyW5
 Q68c9QpyoK9pP1fhrJbnZoKBncKN786LxZkuMcildv4inwUCGHoWFTMLN9BvJcwppPWXR9o/z
 X1NqxbMDzjXceimEkpnJc3u3/MPo2QJrXMZvZoG4TY/qR3OmRU+RGZR9mW1V2JyyRFPY+elku
 mV90TW0V6lgOWnMN8dAOc4C7Lg2SQQKZ7S5zqzW06JSd8LfSbmuznuYtBObJ4drUOSnh+V1ec
 0vRV3MIqna9JJ0PgHzLSyWGXDESq8oJjjxNJwZj8L8dPdnTRBRLVsIF/nJoRh9OljHbC1mq7W
 Lul83xjfLQy7sGE5g4nNevFPgFO4P4U2eyzn4qs8qQ4rDF5rNfbTBieW2IJn20CK0ggSRoAs4
 qcVeCmKNVX3fYhm3iyv3V+oZj0kAKsOP6dUMp4QorDq6Vr8LG2/dsFC8rnVq+mhhzW+0PaJd1
 pUv6QUFabDiyhfV58veAPDbDujW1ELRFaklx/UrDw380mz/JLIBzu4669sEl2ktRiqyY489Yu
 Tk9d1Q16FKZHm38flmFSsZ9ji2iM0BcGycR+ow9KnzReU5hGrtlYvPmZYa13LxgsXiia+/dIr
 CuJIb6iTGz9SFsGcq8d5liIpqolyfhbux7MEK+JbSzdqOyrH0VYUvO2r5j4X8qR3DhtPCxxW/
 nCsgCJMLGdylY+uVWwCHHeVpWFB54VvXTT6hA==
Subject: Re: [Buildroot] [PATCH] package/libglib2: bump to version 2.90.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 07.12.26 um 09:03 schrieb Francois Perrad:
> see https://download.gnome.org/sources/glib/2.90/glib-2.90.2.news
> 
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

The release notes mention some of the fixes are security ones, so I've 
marked this as a security bump. It would be helpful if you could do that 
where appropriate in the future.

With that: Applied to master, thank you!

> ---
>   package/libglib2/libglib2.hash | 4 ++--
>   package/libglib2/libglib2.mk   | 2 +-
>   2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/libglib2/libglib2.hash b/package/libglib2/libglib2.hash
> index b6203dd02..4898d5ce0 100644
> --- a/package/libglib2/libglib2.hash
> +++ b/package/libglib2/libglib2.hash
> @@ -1,4 +1,4 @@
> -# https://download.gnome.org/sources/glib/2.90/glib-2.90.1.sha256sum
> -sha256  93c941aa17d5eb1d53fe838365f29a8b4e539c222a256d974ec8f30fc413e396  glib-2.90.1.tar.xz
> +# https://download.gnome.org/sources/glib/2.90/glib-2.90.2.sha256sum
> +sha256  edf473b4f5ee70a31d2410622ee605dc4a2c8c46dbc0ec53c9abbaf3960232fd  glib-2.90.2.tar.xz
>   # License files, locally calculated
>   sha256  fa6f36630bb1e0c571d34b2bbdf188d08495c9dbf58f28cac112f303fc1f58fb  LICENSES/LGPL-2.1-or-later.txt
> diff --git a/package/libglib2/libglib2.mk b/package/libglib2/libglib2.mk
> index 23f6643f1..ef70bf242 100644
> --- a/package/libglib2/libglib2.mk
> +++ b/package/libglib2/libglib2.mk
> @@ -5,7 +5,7 @@
>   ################################################################################
>   
>   LIBGLIB2_VERSION_MAJOR = 2.90
> -LIBGLIB2_VERSION = $(LIBGLIB2_VERSION_MAJOR).1
> +LIBGLIB2_VERSION = $(LIBGLIB2_VERSION_MAJOR).2
>   LIBGLIB2_SOURCE = glib-$(LIBGLIB2_VERSION).tar.xz
>   LIBGLIB2_SITE = https://download.gnome.org/sources/glib/$(LIBGLIB2_VERSION_MAJOR)
>   LIBGLIB2_LICENSE = LGPL-2.1+
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
