Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F24606A31F
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 13:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZMljt0sp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C386340674;
	Mon,  7 Dec 2026 13:10:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F5yT5x6BVECE; Mon,  7 Dec 2026 13:10:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3531B40665
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649011;
	b=LjLlIOfwNimoc60ET77VqU3XkWU8fvBHrSiz7GiAeyirnTiJLBfijFo7nl5rAGoemRdI
	 9b3z9UgjpsGKWSNzxfFEdHo5A2y+UhTYKhjAUeQ9kpM0zp55L4649DQ8gZJf3rV4ebmjp
	 6BEnDpG/WcybMClQufVCRXgYeI5tggQvSAKP10nggX5MoVDjLkeccWORqY3RlKEstcQOY
	 7uPHKqRw5pV/gogCEZ4bF0rlUDQyVY9JDL93eE3RulL1eTwMxfx33iIMsKUzdgBi7N8x8
	 ezCHz+oTuXjqHkVhj9HGM4z2KXZfVaRZeSrCWRqBAOG0+jm5uKZaeJB261e6VMZqbVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649011;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=bwekJ0Et2yTzVgpCk+osBOMq0YRKzRvccgsQAUktUpk=;
	b=tb+phym6Go412V9ZmNwkd7FnETgyzfKWYWiKowg58IH7HB00Su/u/FIPtKJalLQ1jCRt
	 MNO6S9q5NWxdpswiuPfMcm0UjuVaqhsan2t39SK7KlqmnV4uDk7XnzXL1o38kOPcqShe3
	 yOoa9OPZvlbPUfI7NPFcATHyp2ArBn9H+5fVQJdazSH21MyW95SkRNMhJepURAoRKLN21
	 DWzxzYJ+msuXOuHmvjR6wV4Kc6U6gvWEJowCKcSHS/iqAOnjYBM52YZmpCs40jubvqBVZ
	 RStjtykePw5/OCl94MlFpz9AQK4bgW7kuuN0Utgx+MXOvlFXtbGvm2IKY4lwyMU4HHA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796649011;
	bh=bwekJ0Et2yTzVgpCk+osBOMq0YRKzRvccgsQAUktUpk=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=ZMljt0spqPHODZULKzKMAFpEC8PH7aJq559diNzVYyGEB4KsQFU+nDcUu20q8lCij
	 pMtlVOffs5ofKPT3s33GVMW0kPHeGJHIkYGfRuhU5A6H0C7T2+N2qkEOF4AsIxJaxj
	 X5EwYqjlERf5/yJTpi7kYXQRZR2Yj1ln2Z/EBWNvtmCcFf4ryxdyfB774nVwW4JfwD
	 qOBoFTatR6/VFVd+YkQp87dcFousJfDzGQQMjp052/VeceE+fP4Vlu9gvTHE8taUub
	 P1x76E2SMuj1IxhozilCBCdM51iWT75CkhzWQo9ZYxqLwk1ew9rYvWohfwcgOp8veO
	 20FwA+9/ns5Pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3531B40665;
	Mon,  7 Dec 2026 13:10:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 80C05B6C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 13:10:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7281E606E0
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 13:10:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LXuFMPYoBd0O for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 13:10:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 80ACE606A0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 80ACE606A0
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 13:10:04 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796649002; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:YxTLolNBWTA/UChyussUUt9bSbS4
 da3Ov0sGUJAjbtpdqoZL0faUxmnHM9aTBNLcQX6/L76ZVWozl9/BCidcvpdEkmnUH5wAh5/6r50
 Dgyo2m/gvvjkHdqCCukfkFXlL1pj2zTrsDCLr4VNBzZUivj4OkVy0cKCES/ccIuw6t/UW0ni4A0
 ctavtpsMmkNTdO6AR4hT3KxllPSHHxCznY3+DSkFytnbRMEVx8HbXMkjmRWyNDsSKybjRIQNEuc
 jXqBgyYfa3bjNHUjvVe4Bhi2xWaYAmpZTsTnYyI/XPV0AjbQnZhxzry3fBPx+JhRb8U8vMzvVRr
 JTo7dsCrGb19UQ==;
Message-Instance: m=1; h=sha256: zXpaiWsnbTPGCWxrzUr3fkEqiiyCG2gORGVghaz3lzg=:
 iy3S8e8+DPQuen4Nti4+TpqhC8O1AGCaGAMv2pvzeRw=, sha512:
 NzeGtKJgKMlSUCW9rF+B/iWYoSKjGmIZZk8m8rV7pb1aEskvH3KPYfeC0c0yA0XasoS7u7JpZCGKwSk5fJFFog==:
 PYYAuYd538lSRstxMZsdVYjw2x+U4w5PI7R5eEJTtpq9KdTg3ottyE0Sl186nM1YtkmOQffPc5iYxIZc/8cJQg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MTABZ-1y1pST1ydL-00ICEj; Mon, 07
 Dec 2026 14:09:58 +0100
To: buildroot@buildroot.org
Date: Mon,  7 Dec 2026 14:09:48 +0100
Message-ID: <20261207130948.3346036-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:drWFhgB8mpOQtbBayxC68CW7fslWtjPgxpZuCD2mlkywO0T+o9b
 q+o+J1peu8sDo0pOh1ABn0qNxGWSISGD5LcltWi4KDvE+Xhk6VXavYKIR7HVyD1l/qcxctj
 Ys6KWMhXw5G3zFyNvUvxNIWxeFHYgLWxn9+SLo9r6fqddiTetNv76D46/SIgy0z5yfvCY60
 GHf5AkienGa2sQBklP0YA==
UI-OutboundReport: notjunk:1;M01:P0:BfIdK43MMns=;DJlQfdbZmhpCIamjnTdmV+1Hi88
 oz+zqYiPorKUmHxAsjtpkCn7HpPe53DZaQtwVybVxwjnDnEzWoOEc430mc2rirR2lpLj2+R7E
 1oNe+qVk7llnzkL5oUHenISTbtKXxyk9vNQ7vuWUvmyAotBfb9vAiyRTFrM+58bnCnlfkQHFI
 xVfiKv6KRdDgJIMbLUcRs6JLoYGIeSSoa4BaoR9lsB973cHc81hdSlnZ6ASALbY2CeECRxMih
 Jeu3GSChxZZMwv9rSTQy7RGonYkgDVZNn4toEPAUmgrXddGyJbdoLKDYrXmbDbTNOPoqgltYO
 soeATMyC4TRLYogK9tWQdw91UGFXxfr79BtfxTbs3kczmWmjAQ5LDTA1gbdtamY15fKeW16KX
 Tx2HUhzPNFvRMWkEUSrNKA9vjLtJDpUr3BrzwB5QAHc/Os2Eunob5FM/ZC9Fzfskz7MmZrB+Q
 2nNg7D+xMtRbuBXCRM1oPYK/+VZ3YCmyKXLnEQGgRD3tTOpCGYXX10y2cltu3C3ciJMCUKGLU
 +E+/YfCOuxsTHLZJitvjV5oYccM5CElHtcGAwattpnK4ai/vXOtrkqKrkeH59pAjtpWwalfq0
 pHIxIJxyzr+2Umd2zvAFLMrReNRof49AAL0suBJDmoxfcm+KyEsqT6n0s4XShKkGZjY8nvBIw
 nxyrY6LcSmcDhRMsgqBK14vgEb+Tv/t8Zj8124KFNBbugTxq4Q9Cd4moBhBSe7p/VJrL3WhuD
 ZubTnw4v1wuyBxU0PIyfC4e5TAvC/R3r93Fx2zJWJil9YFLwq9qimCkXm4+hkubD291qhCGbo
 knwOoQWbhdjdOq7cur0Gz3940y/zY3CK1tyxNtsjOG8EKv6WgmZfjJF6nLkIGaQDW5eAk0qA6
 iKDw45q7cFFeUadMkb/N1Ir/p9ejT23mqZHs4dR8GTiPaGTPB8eaVwNPSZ4C2Z7FgQlntBJQj
 d6AngciVM85k/i1R8i/BPQsEMR6Lsv5J3EUHewpmbQqHWmGm+qYKL0AP9i9hVHcBMelHSDMBN
 qplAuRWsQvfBUpjstNFaLj63Z17b/R0DxZ+4/KStsKMG9RswDrT2A+qSCTTqoQqKDL24iS45C
 U5TgLCAO1ttOBthLJWAKBmKWa+DvxFIvPjhMBBaWGkPZMniKbm4RLVialVoFkybHidjx/h+wt
 3zlVoBUtKS/KnEIhAoKi54nEA8FJ3z8G4roqq5draGfITFDAsI7q2Ngp8FZXugaRpE7Rx8+BR
 L1pALpDAQtN1x2D/H+FOZFi/AjRglc5K1tQBNFzb1yFcjxpEvxTy60oytsPFCU85CK7qgqTk0
 Cq11ULwuGhkIz4xOuFl+ooYbmwZVZpqO8J3oeAylMQqJoH4K3eZPtmscGu7h9wL7IymLmgiYV
 k1TODwE7F4744Xu2FQ9gryNW+oNfv5sp1S1m45QbbgPdSEL36J06qPuP8LbFICjwP4M502eFA
 F/tnhoWKPpgCyKMOT0V9ZQDGn9jLiMOud3OMFQGr8Naq//I3uJoyYNV/JLVgfb0grQS1XA27m
 vEzuoDNpNz3wmaDQX3vY9g+8GmrAv2i59aSfUhh/Ye2rvqAINEiuBHAexwhq9VxHzxqyV/7zA
 2B1aYjS6JuOxZHCJm/ySUmGRm25SGv7N88UvTm1zM0nHVNDm9t6krVr5lhNHGoOn51oG+CNcb
 9Gi38YxnmIUD6P2Z0Ho7e2wmYLvmmOl7VabOk8GNO+jHVZzFCcNRgGsGSpPrY6hHCBwNboKBy
 52YlzbLLbCQV2iE17MBVnIanPp3dC3k3b0ellwNKNFa/xfjVT226nVctNoEiHvjq3ttyuLtOt
 7fIj3HcnTrDnxHbe/oRJFF76bLmWmE2XqAqoKuM37oC1NmnhDBQhEcdt7ik4CEY+0CIoJ+XlP
 fC1SqbL0d93iri493S8z/K+HG2Hi3SHI2h01XFtfgYDMuejNSEv5gC39RcwQL2+YKLh8ziLdE
 fMAG+Shf1zjXeyBxNz77VjmmSwzJWX/u0hakkKcT6wW2f5AY6WaqajbRv9SUK6Wf4299JtuBu
 adO2BGBkernVRbxTNKTkCpKwCcjc7FndFP/ULQsHcsiPcb+F4O+KXjW14YPG/E5btc3LATl3S
 D+YtJdpblSxsLSTL8w3odM3YRaTNIGLFf4WSx01IESvQ3w8OyyCG9yqFDOrHI74edVddKv20q
 HmFjkG+Da1r4Gv39biJiz8zA+KAgTra96+skoj7lNa0vq0zeHv40jHeYi4u0uzp7gNqTPXAqo
 WOmPvHKmkscjNN/v6ajoYtcrSHhxwu/UEsfbo8UUHgpVT1yD9BGgXxtJQeg/4PMNNpleRMBin
 1E1jAzLlBaJuG3Wi5WZFAvJXD8p/llDUGg1xSIGqbuEB4wP51+/F6dw0z65eE81I2fkrVIvuE
 Ggh8cowGQ+CBZunvMv0xtmrLmHWqfxMCKVtQqMvGkD5Y23vcggyV/So3VGajrGwZMlWjhwFeO
 J5XDKQoSBsYdZrpOgfE41gdBZ6lCButCB2Jwbi/BSw9wUOuRUvAf1S04Z3p9ai1/ZFXqOFeeo
 zTotX83xfeo7lJLQeMro19d0D6DDk9zfOdU8MWkPsQt29wkXGb9qe/jg69pQqyz4S+E3gGMxn
 +3Q5cqxxGE7BfM11DLd8JwKfU3QgumahBYCouC/zWQC4aeSxOEJrW9w+mquwk7/GJZTjRQgaq
 pZ5cfuCc9o2V/wizphOuo6BfpkCY5XfcppcuYezAXDXRWSvZ2YCPhj3Sp5xHDHtvuzPcCroi6
 Zu+0p7HO5Wm9YypoajRHrZa/AGZue/nnlKFgw5/tWFOkyTgPKwW2N73BnSpNM8eZBWCXMqmV6
 HA6KNShUNJw3uIUYCbyJJ/BbK36q9T+ud8uRG0LCa+Is7dqz00hgsOXz/kshCFQZ50Vb+71sl
 UPOFJLfp8f+Z+HjBbJ8/x6BVuN/6HqTE6jfsMJQTD/N94DaJyX/O0MSXdV9G02pmBG9YNV1rj
 Nr1uYL0LRYV1e3OOkJJqZeY+i+lkUNcQ4mFe2NY9KYabw9i+SXnhIODQ1p4uRcTnpv7wddd1q
 22FhaSTFn3yQDhsdxrEfcmfrDRzF+cUxyMWVpEgoU8ETi4ucVTsUpoajD8klTDEVWTJWpvjki
 d8aKHbhplVyCPE0x+LYsFg8irWyaviNkomhk6iBT52/4vX3R92yr4J2YLJSu1gJuoRCj5NJCY
 u26Z7z/tmyadLcToJIGa16kC6Tj8uboPsfWByAIZHRZVe+QxjnhKXlcg9s4w9WKLBzyPjjZkQ
 UMYX6Ra1Jtgh/5BfQu5otOC+4izfxX74OBm+ny+ZTv0Al4sRJFrGMlNjTohkJAEc7F+uU8CiB
 qzLqBU3ie/dtCzTleUwk4m6LLLVjNQ/WUXof4kyg3esRDfcrmWWGdpoPns5BxNCO7ACULpHMU
 OGqEVjppHC0im4zy+cKZUChjIy304kNx8MHUfppnBaVx7zPIL9TF/O6p6R5NFb1ceOrOsfNPj
 a/I5AuN+0HDZc7QZ4MS54ABCXz0HvNaJW/6Z+PSKhAoT33JSYtVGLfkMpL8HafkUZroyub0tQ
 v6K3mgJTWXw6WNpZDhvNpY3TX3hhaQE9yYLZ8VrG4iTSm+gScBvGLLoQZZmAs32PPQ+nK3GMa
 XWLCsrQPax1TFdGaonRC+5js7WHZs3YWvwUFJjq009gKzW+fLDMtziiK8NQVwdGNT8eUzeJK3
 BCkyxsbP/SpSzB3VwssP/OinDdX5wmmILZQlYx/86QV5D9sSLpv+HdCU/Upf3NNZycmCsirYo
 K1zGCSm/6S0s28tH3Mdb0hkExDsK11L76fdaAgn7bAFt2WJ91ptAxPU6/CjhqEJE0W5PxgOKA
 Zq1jggZz4kPpwUJ6LHT5C7MAGlSLdh0cqrkDMCGUi8hMxsStK4P+DPg6Fd+0drg+wJD1HfY6F
 xa33moTr8XgOxogTtnoVj5594vpX9E4EZDinMCuetsUXgNn/lPSrTCZlxDmKC56IyF5FBOgDu
 uHAaovmwjA2IqqTXBMkQhwJ5rBosu0kRH8iz0VGFmenthfDiYqJpUDVx+ve4smD1E1KftplER
 2odzxT0Liu1oczQY1bqyunhS4ojFbtEFG0zf/v90mvyuidPPLQU9qP0wpYdCg8mFOdREB2SXx
 dhyl3sgyP3JYPGe8yHfpydbioPPdjJ9wMLRdohtIhRumdlM5DzRaVIzbbStIjoMuoJDPC9d7w
 08rE0KkcHscREwCESgUb5pGf1UTYA53TMogup2wUDtZicsgZxlpvU/kfgSM7SwSrB2no7y3a4
 p2gouCdvr6d2YPDi6or2sAcIC7EdLAYEYV8bEEs4Hkm3CciSztp1m6rVQOT3GP00l2hIRBK3Z
 HuMuzkZQrHmCMxdU4FyQdOhfytKj2hoJ5OZjY/I7h6fnhYFgdwBKBvuvH89fEg/5L7FRj2t4l
 MU5lpVc7V3BiXm8p1uLyOwGm36Q+ECqhcMKbnqILIvt8lbaCoXwve4sk9BLTL0nuI9BcD5Ixo
 orUXMkFLAR9/KDUmRKqLsbYUrK6tzODkNaShoMOYDRyFUpxmhJWV21bTusuyQwTWjO0eZw84J
 na+H+mmBbxhc6jmy0fWRdCmwuGpsPHdb0CpO19zexXgEsMBmGS59yDuzi9GrS7IzatlkGpfsJ
 voVy0A3JcYO/GaTp6Ui7s1XgWX7kknZyveyM9Zl0syh6Q6vXuTBKs4aBFpozAgTzvKDQ6MMHv
 ILCMJwR0Hxy4X6cy0JE/X3Re2Nuyg6O8umpKUvfQS0/wcfkek09KZmcohFtvEJggEfDKRM57G
 OyAfLswq4fKY4JjGxQ5rIjSW8VMzlaZBYppY65cNJ2DRRWqfhTlqReYVH6bJYqOAu2jnicXEJ
 42SM8ZXWLDy/T4XELxbG/azc4NdbcMr20It6zXJb5AhGzNTgfRYh9qL2TWnk78KxGnpp5LnWM
 QCOQwllOzLCUDX4IbltXNkgbc28f6UtZWhSGpCs7UnDWgelC5bhpmPHOtsaOc5IGoZhVhYb3n
 DrI+Yu6oXUZRWEDAcRW51nEtZCLvYsy3rMRu78jicbXI33k66AXE+1nrhsTgfNEB/QSeyuWL1
 vg8BwmDlFgUNZgSfMIbGaBagEaHAbtz3ukNH8CUyRxlDewuqA5I89T3oQiskBWlcFnNdDIV8U
 96r3bbAh7g/qFuQKTjv6tBLxhcYlHXeQQj1y8PSBcruZCVRB0s8RtfO1vYDvaFakgHXpdlOTD
 ls+Qwb9+d4U7yf+FdMFe6dc6TacmQTkukhhP8iqSaUiU2rX8DTzx34eGm/HLXdTo4VEgKvhp1
 pAGiaV9foUReRVE1lL7abT2lPYOAXQ8JImgelA4BGx7OgMXMpl7RlAJVgUcajpuw157gH1rzT
 JXv+sb4xPaoaB5FhQbAGueLoIcoabM1JmNQZJDxRhIuvfS7LJcWIUh+BQ2CQ1UsnoahtZixHt
 PZnvlVaY/pstKI7YWDOvE7WNo57G8MkntHAMm27t5YNCtHqK37ck96ktemnZtH1k80qXp494R
 WadXJUVRT9+lEvvmUIHDdovnlm0dgrd0GOVMv8+oT0vsFDcL7JySW6vnaM2TUawu564Bk1cIm
 aQ/b+hz1JAw2Go9kX3d4wTEGN0eLqBbg2iOeGA8Fc8gqnXLOlPoFVNla70ryhejZ86nMCJdWq
 2o4iObK6JeHBkENttd3NcWooLhxkG0GQbPmYMe0IJKGvH0H/kK1Zp0nfwawUIRRL0zXjyESgh
 xnt+ThSFrXOK1fAspM0ls+J4ORxRYEfcXLJWI+5177Hb9pYWgG49ERHgmObTZw+K34D4JbsSb
 gFn/sPV+6ZVZyZhlL6M825egsKeQUk0ruwvEuzKKISrGJpkTiCygrwIFa6DOUl4Ty1nL+7hY6
 WWlNNTTOdwbi9nZfs6CXQv1H7isttFC9VMOCMD5QPmq5Cca4pT3/7Sbhq7/NnAyLjJyuTQFXs
 eKD91lYs1gJxnBI2GcgJLrzCWV318z/j/ZU5BkOLYD0UISRfRaBR7YbXUCU/nZ23YsLWibBBs
 C0v0trKSmtzQeEW1XexqRL+ikqidaDr0ej9GkkZIVi156UxegdaNY1McKOTVoXOXj1lgSab2w
 8OOkm9XFZE7yMlQGkDj6Gzj95cLLSneIVfGFWCOg6Wgua8KDW5BYVyHnWxRnLL/uBoHMoZ/9x
 fGeDYq8/oUS2yy+sIkrOn+Dkfp1uE3BblzoFzbiQOP7WeD66kz3pHLAcmxdGdv5o2SBCTQMdV
 Ahv7mdVbqvtqNHrkt7rjYeU6SHMZfLaQTc2x5fiflAsT87ukgrgjPZoh+bSuhs0TOmhLNai8j
 VoVoBGht/GLthKRDdT5otmf8N8OerMf4RHZ4tBGsMgQZtnydqfAd6LjxlSCRhsk0Bw78ICRBp
 YdT8QJxPL3Or6hFrs1JFzAtC8zdGovYWdADakf0YD7IEvmiLmo9eoNXsIa93VmEB6xGhgb0BB
 nkFCepb/lmxiUpAAt2xera3aXzGltZB0BdqzzgulDT92sPETQRjz2KJ1jxjIXfQIhcahS1+f5
 qUhMW/XL6EQGkItKqCoTg8n+UF9GCKkMv5gwu5IvALJR3pRxSwk8FBuKltv9cFCADPebCyTgI
 NRiahGbP3UCQe1sbEU9r7IHNt4QSbVTTw9mWhQjqGo9uVCfYs5olXBcyzjtjcVB2OGZohAHlR
 Dw8WE9Sq71H/HaErenHTBqJXw6EURBVt9Tl8erlAzEaTRbrH3BKKGpn9uhkcfBuMHRudVnYv+
 QiRqaqkCIrEhz6cil2V1zGLAcQVvJTFdlwaBqtUs+NSRFFtGdiLov1eyGIBhj5jMUg1AHuU38
 cDaJoj1IHB8fc7gM6C7kzfeUcQTWWYIZeJy63y4Pf7y6aKih0+brzl4udNQapH/1txIrcvsZk
 /AzNvZGFuXh8wUHZHILgbbrhODlOUArhDTpiUsuRPRxV9+yjaaT0rMtSourUkSO6R/YgSc8M2
 9RGwz78hybLNAMbmEew8+/5R6yo0zCuhI5swXsTASglg6+RD2+K2+O33lMvlGgjQFY6nQwS09
 sn4f97jkEJW8iApAQH7Y75gyj12rOjFOim5mOM4ilD1ZhG4wTv6Gfy+VKH94ZwKxal7A2VwoT
 DIEgabtSQhq+NCE1yBU5pF4otsNaI3hB8MTxeZWK9knlVqia80HrQ1LKokxar30Kl7sS5yv9/
 Ijdd11dl4BY/ujxE/Ux2MVzrPC7XuFCMxEy7haKZdLDBb5OTHD+4Ve1m5ojW1Ao9RMU42Pzfa
 55KjdhELxJSYstDr4kfQunb1UADBurPhPKTlRydiFjXD3ygVGe6mDUcD7G3IGdvSi2Q4eG/bm
 RW9T4on9jnMSgqK2DgKL158oAvZq7x5qcMYi/ok2L2AEifezAaMRzVezMCs0ySoZbIifdqASG
 kpBc0xu4m/wiPIEs/Lq+PsEI5G3IBW99wu1GMDiVF67xT4mXM2tR1i133I=
Subject: [Buildroot] [PATCH 1/1] package/eudev/S10udevd: let udevd write &
 delete the PID file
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
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>, Bernd Kuhls <bernd@kuhls.net>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add patch accepted upstream that adds a --pidfile option to let udevd
write & delete the PID file. This lets us use "--daemon" and still get
a PID file. With "--daemon" udevd forks after opening the control
socket, so we don't need to probe it any more as was the case with
start-stop-daemon with "--background --make-pidfile".

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
 ...0001-udevd-optionally-write-PID-file.patch | 85 +++++++++++++++++++
 package/eudev/S10udevd                        | 18 +---
 2 files changed, 89 insertions(+), 14 deletions(-)
 create mode 100644 package/eudev/0001-udevd-optionally-write-PID-file.patch

diff --git a/package/eudev/0001-udevd-optionally-write-PID-file.patch b/package/eudev/0001-udevd-optionally-write-PID-file.patch
new file mode 100644
index 0000000000..123ac219be
--- /dev/null
+++ b/package/eudev/0001-udevd-optionally-write-PID-file.patch
@@ -0,0 +1,85 @@
+From bccb8bd2ba97009d9713b293b67e8a49c7975ce3 Mon Sep 17 00:00:00 2001
+From: Fiona Klute <fiona.klute@gmx.de>
+Date: Mon, 7 Dec 2026 12:27:02 +0100
+Subject: [PATCH] udevd: optionally write PID file
+
+Traditional init systems need a PID file to reliably track service
+processes, let udevd write one if requested on the command line with
+the new --pidfile option. If --daemon is also set, the PID file is
+written after forking, so when the control socket is up. The PID file
+is deleted on shutdown.
+
+Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
+Upstream: https://github.com/eudev-project/eudev/commit/bccb8bd2ba97009d9713b293b67e8a49c7975ce3
+---
+ src/udev/udevd.c | 19 +++++++++++++++++++
+ 1 file changed, 19 insertions(+)
+
+diff --git a/src/udev/udevd.c b/src/udev/udevd.c
+index 6a57549c3..f4aa73417 100644
+--- a/src/udev/udevd.c
++++ b/src/udev/udevd.c
+@@ -95,6 +95,7 @@ static bool arg_debug = false;
+ static int arg_resolve_names = 1;
+ /* udev.trace on the kernel command line */
+ static bool arg_trace = false;
++static char *pidfile = NULL;
+ 
+ /* Like UdevConfig of systemd: the settings of udev.conf, the command line and the kernel command line, which
+  * are merged by manager_merge_config(). A negative log level and 0 for the other settings mean that the
+@@ -2674,6 +2675,7 @@ static void help(void) {
+                "  -d --daemon                 Detach and run in the background\n"
+                "  -D --debug                  Enable debug output\n"
+                "  -r --ready-notify=FD        Notify readiness via file descriptor\n"
++               "  -P --pidfile=FILE           Write udevd PID to this file\n"
+                "  -c --children-max=INT       Set maximum number of workers\n"
+                "  -e --exec-delay=SECONDS     Seconds to wait before executing RUN=\n"
+                "  -t --event-timeout=SECONDS  Seconds to wait before terminating an event\n"
+@@ -2695,6 +2697,7 @@ static const struct option options[] = {
+         { "daemon",             no_argument,            NULL, 'd' },
+         { "debug",              no_argument,            NULL, 'D' },
+         { "ready-notify",       required_argument,      NULL, 'r' },
++        { "pidfile",            required_argument,      NULL, 'P' },
+         { "children-max",       required_argument,      NULL, 'c' },
+         { "exec-delay",         required_argument,      NULL, 'e' },
+         { "event-timeout",      required_argument,      NULL, 't' },
+@@ -2804,6 +2807,9 @@ static int parse_argv(int argc, char *argv[]) {
+                         else
+                                 fd_ready = fd_ready_u;
+                         break;
++                case 'P':
++                        pidfile = strdup(optarg);
++                        break;
+                 case 'h':
+                         help();
+                         return 0;
+@@ -3057,6 +3063,17 @@ int main(int argc, char *argv[]) {
+                 write_string_file("/proc/self/oom_score_adj", "-1000");
+         }
+ 
++        if (pidfile) {
++                pid_t pid = getpid();
++                char pidstr[12];
++                snprintf(pidstr, sizeof(pidstr), "%d\n", pid);
++                char_array_0(pidstr);
++                if (write_string_file(pidfile, pidstr) < 0) {
++                        r = log_error_errno(errno, "failed to write PID file: %m");
++                        goto exit;
++                }
++        }
++
+         /* The caller arguments of the uevents udevd triggers, with the PID of udevd. Unlike systemd 000f4fa03f,
+          * which builds them before it forks with --daemon, so that its events carry the PID of the parent that
+          * has exited, after the fork. */
+@@ -3425,6 +3442,8 @@ exit:
+         udev_ctrl_unref(udev_ctrl);
+         mac_selinux_finish();
+         udev_unref(udev);
++        if (pidfile != NULL && unlink(pidfile) < 0)
++		log_error_errno(errno, "failed to delete PID file: %m");
+         log_close();
+         return r < 0 ? EXIT_FAILURE : EXIT_SUCCESS;
+ }
+-- 
+2.55.0
+
diff --git a/package/eudev/S10udevd b/package/eudev/S10udevd
index 4dc5eb3566..a392b4cc9c 100644
--- a/package/eudev/S10udevd
+++ b/package/eudev/S10udevd
@@ -20,7 +20,7 @@ DAEMON="udevd"
 PIDFILE="/var/run/$DAEMON.pid"
 
 SETTLE_TIMEOUT=30
-UDEVD_ARGS=""
+UDEVD_ARGS="--daemon --pidfile $PIDFILE"
 
 # shellcheck source=/dev/null
 [ -r "/etc/default/$DAEMON" ] && . "/etc/default/$DAEMON"
@@ -29,8 +29,7 @@ start() {
 	printf "Starting %s: " "$DAEMON"
 	[ -e /proc/sys/kernel/hotplug ] && printf '\000\000\000\000' > /proc/sys/kernel/hotplug
 	# shellcheck disable=SC2086 # we need the word splitting
-	start-stop-daemon --start --background --make-pidfile \
-		--pidfile "$PIDFILE" --exec "/sbin/$DAEMON" \
+	start-stop-daemon --start --pidfile "$PIDFILE" --exec "/sbin/$DAEMON" \
 		-- $UDEVD_ARGS
 	status=$?
 	if [ "$status" -eq 0 ]; then
@@ -39,14 +38,6 @@ start() {
 		echo "FAIL"
 		return "$status"
 	fi
-	# start-stop-daemon returns before udevd listens to kernel events.
-	# Wait for it, or the events triggered below may get lost.
-	i=0
-	while ! udevadm control --ping 2>/dev/null; do
-		i=$((i + 1))
-		[ "$i" -lt 50 ] || break
-		sleep 0.1
-	done
 	udevadm trigger --type=subsystems --action=add
 	udevadm trigger --type=devices --action=add
 	udevadm settle --timeout=$SETTLE_TIMEOUT || echo "udevadm settle failed"
@@ -63,11 +54,10 @@ stop() {
 		echo "FAIL"
 		return "$status"
 	fi
-	while start-stop-daemon --stop --test --quiet --pidfile "$PIDFILE" \
-		--exec "/sbin/$DAEMON"; do
+	# udevd deletes its PID file on exit, wait for it to be gone
+	while [ -f "$PIDFILE" ]; do
 		sleep 0.1
 	done
-	rm -f "$PIDFILE"
 	return "$status"
 }
 
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
