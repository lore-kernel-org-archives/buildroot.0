Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9694A606A338
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 21:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XOA48xmH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 732E860A59;
	Mon, 14 Dec 2026 21:43:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HyXtfZH53ayj; Mon, 14 Dec 2026 21:43:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8691C60A51
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797284595;
	b=NtShjwMLKJueKf9ajKG/ROOWkdO1gYsje8gLDB7CZj5YQqdCCyNVAipVtp015Wr1h8Jo
	 N2Ik1njfHZ20h3JvLrOj9gR6w1FIApYy4XHsCwdiXU4cmZJJBfSSJbEf3JIxLWHsZZBSc
	 0DB+njy+s5bRQvjtaqUHJg1jZBiBTy5Q0utr/0Hl1rJn+wKZaU8ChXBgMiKf+IB6MlPPm
	 TkaFPb3oJfuZK17eohybrKbthlOtk+ooOgb4NPnF9M8vgsqMFNbPbdSr7e/FZnbUpa/RP
	 alBJNA6ym1Zl2GEeWDOEtPr/C7mqq5V5iU5C0gb2yosh2UatScobd+DpLhnmgW3VOUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797284595;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=XW8ia2s6/KDvN09XLATcUPIwQlEaMcrOWe9CO5n2cC4=;
	b=QBLPaBXZ4NLOKQzX6hryqdgzdOvSMHSbHNH0yW8QEORaGqB9PsjHJP1gCURjS7qmtEoK
	 ZWRHEmKmACD2LLe2eLuocJPGE5W8/HuEYHJC/eJlSfMRKZWcxYQAfQhUCp1xbssrR0ajJ
	 diP8z/+ygbVcxVDGP2I9NbCMxbOvnBg4ui6NUD1vgApYJGG+6//dWWkl21iCKjFpBvJKA
	 d8l1dHFnq1OLBuFlntDtosZ3ahjP3u8i4Op9lS46+9YUnQApSDM1GdezPUB7RFAV2ZtjK
	 h5aTJBU24z1xfoIFHhPS1UB+MBqJgO2glCIMLhmVcesyEowuNhUMOInORzxyBfTBQgg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797284595;
	bh=XW8ia2s6/KDvN09XLATcUPIwQlEaMcrOWe9CO5n2cC4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XOA48xmH9KZYJZ+FccPrMTRJ9RpsI/csZxUdtL57thhZr5LUMuw6Es/kMbSEBEH8m
	 nAIRBoDjVfh71KYGZXGWpZYdjq4oTJ1GdZ5q4cc7SGDz9uun/OfJAwcDT0M+EG/dPk
	 b7R37E0TjMncd7brzaOcOgL0f69PN4Lx6llyBwwAY2h5/bZEONoPfaPb0VPki3WBqp
	 lGn5mJOK/hHhsyIvypYkoVxnNeqtkIn/e8lDezx6zmcuaDuOQZuzLMHrLR8hEiuZrD
	 Y/iBb3cgn8b6viHRGBXxJL9f1hn/XoQ1XrIqA/zlPd3cIUL3fGsnyDE0kMrgIE1mW2
	 OpleFNVTpqEAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8691C60A51;
	Mon, 14 Dec 2026 21:43:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AD29C1E3
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 21:43:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 943E980D62
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 21:43:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d5FdBcDG1aGc for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 21:43:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 311F280D47
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 311F280D47
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 21:43:11 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797284589; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:eE99ZwLDmF0HjY/oOkMz4VK8maxd
 Sf0P54uZ7gCcGD/7ZPPCt4WNU0LO2dNHhtTjUGPiDpxvNecsJR82acOZ43S60hEqRpYzes2TVqi
 BFhMBYbJBBUiEmC+zupMIAnUGe45tHwy1QuKwphGkerU+phMKy6ygkCQuiabV9AA+WmMfltrzbL
 MKwi0W34gKz2Mq8dSDlnm1nXgrY/2KMekTYkaPh/l4dSnajF3ZaMDNTm/tyVUX07OZ94NhGJXC+
 t+1Hs6PGISvygviwXckRrL/OT08d5iCoAHFPNu+4pQ/fDsiZuB+ZQNOJvvdJ4qA4nHgrz/DVO4m
 r2F47h5LNI7TNw==;
Message-Instance: m=1; h=sha256: z0RgvzR8NOdCv+wet6oBxk8NCvLRvFwOQvco+NQZ8Zs=:
 CaIF6TzIHmLVErU0XTE4mFZc1w+7T3mV+0PTKuvoFaY=, sha512:
 unGcMvu1T3u8QtOhcTZxPQ08IuOHEGxaS8AA02xRA/Nr09+OhDJKf7yQ+LF3n+dzhF9r+lVmJVehTyzqu00a2w==:
 qhDN27ncPL4RfsB5HsDojrm6LnojjKtDjyPw0k69im/u+AE98yh6qxQxYO7lVlqR6m2lLrVOYeBXs+1kMoyjNA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MCbIn-1xVDCR3zDX-009g5L; Mon, 14
 Dec 2026 22:43:09 +0100
Message-ID: <1a3603ee-18d7-4369-8194-0016fe995e70@gmx.de>
Date: Mon, 14 Dec 2026 22:43:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Marcus Hoffmann <buildroot@bubu1.eu>, buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>
References: <20261205160731.15207-1-buildroot@bubu1.eu>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261205160731.15207-1-buildroot@bubu1.eu>
X-Provags-ID: V03:K1:gGq78wEJNMHI1/l1p+9WU5/YfP9qJ4GP96RGCFXY7EgvrHo2kFR
 UpixbprOt0jM++Rd0Ee+4ZBoX1QQs7saaly0CZSxHyGLTTg+Tkr7n5eHy5AaxOSQw+nbIH5
 wEN4WKebxnWAmnsdpYop4vtawnqryBKLAemt3Cq9BN8ttpRvx5wdOZiKZf/g8slpahB9EHK
 9orcY4Z1aUYRIyMpEHWQA==
UI-OutboundReport: notjunk:1;M01:P0:qLN+rjx8j08=;1TqHUu05B06ZhgpaUygsrRWzdjV
 Dgk5geWV+7IxkaHPdDCyT5jpyyqkx+wqT7+SDs6qG+joTxo5SszT4tFnzz2CK4n4AwboIfblG
 lav8quCnLjXe8F7F0wtw+CNquHfhoKtUA+97ENgAnmbUgZX21IvG0yFixau5L96+fkyb3HFQ2
 G6yt8T3VrAKfDJikbFJ5MxtGBpoWooo5+RCsLhVRyR/ZE5pLwkFIQXdKuJ1D0xuv+XY7mnkYG
 nZPLpQGwAsx/Q9Ak0jsiLbthpyThkBjfYx20cuzBbQA6rugWCE3jEo+L2b6GoJOwvXU/RkrWK
 cl1/J/BUYz55Bi6ZBRtpeCVhgwcghZOCUYayvRF6WgaGb2ayk7zlGWYEIwzcF1KOz349UiV5s
 ReATRSoTrUsfaV+TaMIphHIznut+H5SaK3i3zck6XLnGanGj77WWrwOMAREf3Y5KfKcvanVVc
 /v/oXTtUCRAd69MRrvwfnzVnhq2X2HJQR6Ha+j7PZgLH2vm2kt5yKV4SpB/pAakYpD0toQUlV
 YJHd8OK9OCzvwXpFfHgXP6PaS9kgSuMSDys6qI69IaWYZebg+zEyimkjHmypmb4uZwqvW6XHf
 fI0FPgZTkO+PU2qtGJRB8FVYB6VNfS3pjB/XWV9EKEJK1b5lXBFIQ2cYVorWmO2dryrRI3T9s
 ml6ctJhTqjQzxtPqii2BS1uQZeHltcvH6J48QWPLibhFQdCeSMYwDrKMNArLewAq+y8ePoZxJ
 hxcIsZUnu3C8gTcwPtxzzTAmN+0k/DPM06AMoO6xVnDZ7KKrltbqFaS3FRFiEVz1ywdmUXfn4
 t/TCdQmc2spUU18DNWe9qkppB8EPvRRka90syU9u3frNtbCBoNimGw16juDkT9JmkGhDL4B8g
 vcwnZz4bhNC6jYKtvu6kx03cMOsqSEU99NstGr7HgacwJOP03GoCOyK97jiQo8UzF+M8xmmyx
 0133yLt+2wSv/r2Fez3cLfvaA1u+f/wGmC4r32v3uXeHLB/zx4mQX7Qro1tDk7tnw5axV3+uh
 jKANmtiRaHF/UJVeUtPHw72jhITn06lefbykdGUH5ZQiKI3pDG+cMcZ2n1CXJ/tYH+d6MschY
 Ta1y/YKHY8dn+WMxxmg9gSWaggv9TN6VCDmEIEqReTGLca41DNfEBjbafmifMHOt/Z66JmsxZ
 tHRZg+T/nyjc57cEHGg0qnPs9TjcJ6wZuJnTNGjCbfa0gM4SrXOCBXGOoNjRWtvUhM2HcLKrj
 FDjT8LV5TQGR8k5NMDp1p4TLRCv1IZf2m9fHQocFdHNtii8OfKkna9ct1FmcAhkimt3P84I8w
 B8/xB5w4lgb99voUyfbd3Buk4skXfwk6zMhw5hMS+6WW20nL1xSf95vf+uwdD1QTcou/vR6+3
 fMh5UaD/MJj6cZs/fcc8X+aPN5Mx9KsnO3flaGS/+bzmrli/njhBRf3O5ORV2m7A5e8AkaT1n
 PMjBlSc2+TnWjbon5KkkJ96ih8ZOC4EDd25XidJuy9mWdfM8iCORwKsm3d25rQWlYVpYB1bAE
 eCyQ4QLFYP/xDV2VyXfk4jjDQMKeF80RjXqTKHgsaPsblf8B1KhFEwKHjYrykpYEoq5/HJegm
 ORtJIUqKEBcaKubH6PAT6VaoAQ/XJ3I/fxhJNNRMQFT7WKQF/Vd+XWRzSe0xL3kDjlHMbbqhI
 /MHqcrOAB3f1AySwFPAA02es0F9eBb/ZVi+ezm2KsaW8ZxfMQGBe/9jti7OWkS2qmBoHi9GsV
 RTrj41Ot39xH7QQkpGlRN62J5Q/0/L5XQOuixfE/eqqEmNPYmy5cWfwY9DGEGOTucThGLT+Nx
 qb6YmFyvKrXjxR221f12TM0tV6/EYnZLQB0wW+CbfZyAmeWZCEgajEwNXPQkh/dXNPQe5MqSt
 f3REChp1aoKXnY84dk+N6JrR5cLCHpcWl024+tlysa8UHyT8qSP+qpw/HrFlyQaOsplB2I6VY
 00I4DCrwn9R7YygtBrrj0t/n0DH5StH5/pWO77N2zoEgH5DQtQVjfhQHaneCk51WJtQFyBw//
 iL/lPbmXt18B/0ZCEvSYA21fmTIU5Wzg/d15agPXE08CVctPl981YHnQl6H/yvxz8kfa6ym6j
 6J+OzV406o9Bo78cPrOGcxQRSe4wilBV848cpWaJRsrSJHik/bSG6/D9rQ403lnbHBxyPjaLq
 wVr175tz2gnU82C6sIMtiKbdOdR2RE5xsF1UkIMIGtIad3KLuj7AlAimUfVAffRS6wJTvRgeK
 0sPh4mC94Fbav7GVL77hvlYEWnJaycGrTMlbLvHqu4Fo544Z9i/4Lz5p+OKa2GrYtetKvBTpU
 M8mdbLpZwtSiHK5zibp7AA67bR4Gm10J2OOHOuFoZX4v7js73PDV1F+WsiiSt0NKkHF/plOz2
 HkkAe+jKbMFbcB6ZPBb+kKaa0VJpq4xhnR68uTvQAmXHlC4iQW/EOZ6iED2KI7zizwJ2+4T6p
 TevaZz80XUCbOBTDZH0kXACjS2wOSBu2ZP7jybSUamoj87hPVRdS63mEsMhvcUi0ipa77DgCK
 X/AzI2vdE+gTkB2kpvRVqHbxFXi1kGI8aHRONZlW7TPGq7tjPUF7BfCObkJeUXlQ2IXFm+W76
 qHf/m4GSy63N46LxGBPMP048+TvbPuqeCewFmWjO5aEKjjbjf/B229l8FnGXx9AK8zoxMVCWo
 /DtrbncZmBOg8AxSWKAR+TdQCHiDnAhvfaEIgOk7A+3Tx8Ud8zoEvzXwHAkdiiPW2Jjo5Tyst
 wEKisWCwH+Zsv/6eDDKUzXN8u5j/aaurE1zScqHlowoxMx3krlRRPrVaP51oUHKeEg5AZZnhc
 6loX3gX3wx3NxBs2glxaBfwPHN1IgtZ2TgOv9WbZcDmPnP4fK5+yGwyAd1aHyFbEOT4tqK83S
 HS0RCzYt3/pDPmoo704/HCaA50pGGzJaJZl/5XC4QsmaXF1P3rGyvbmNEa3macFrTlOZG6WOB
 hN7Q+qWsTmZHgi4GGm06Ztj9iVWepjs689VcNU8HQas0YGwzdivZJQqqAU0eyL7d3KfYxsbyQ
 DwADaoGGiFBbg2lS7PBMsRKynqHBFY+A7lI4B7aRV5m5Xu/zsEv6LzvBv+LuvsAyYFcEEesnr
 QHNxKzXTux3MbkeHfUx1tpY11LIP4IALljyMIjf+RZWmcP4EADGXE3IHtgRDfdYv/71gjT1pQ
 KXMhH+ZdGhM5UU60OeRbG20gROGoTXD3w0giVjPpP/dmrdVRIU2xVnhXXLPmMPaIaD+Y5oU23
 ybKDpcI+BmEVKaGPvkFpVK/v+/TN1kSXBap+mEnJyxD3WBSL9IZ9tTXdDCorpmVrMLQzNI6w6
 ZPWeVhjKhaW3dCC/hc4UUHLBNx6YCmLWZH11iqa3GpaRxBYZyw3RUgkoCV0GC4UBl76YrzVKo
 ewSTd1PVziFkNK3lFlKtqwc28Z1sEPCptAV1hBWzNO60YMqfdghYGwBuysP5ZLnO1/7RFp06v
 lhd3fbugNwl3Q1Vb+35nFXGgdegELQOjRgI+Bg022c3CFvc0yHho8ALWuzqWAHHNvn9ZdKGSY
 SrceCfqbpcp9jbD7FjvIcGqhnJngYu6BRwqMb8ZMbYinsaG7a1fqB1dpz4DjIZK4YDqgXxuU+
 HMl5lOr9h0OuCFrvcHq+sG8K+HhBlFYTBeGKFkOzxSTCVTB4DYUYD8QkU1kwt1r/L/doLTONS
 pjaxeyTSFO66vp5EMzyPwVmw3RrWnB9Htmvl0xd1G8fNIyrBTXe7qyfrEK0nqbujv6Q+QO8eL
 VGDIqYezKa2i9r2f6Yifix1jJCcSyfOW4sWSFSLdVQa+ruX9dLUo0SQkwV9f8Es240F0M84IW
 8IWp5Ph8DKVKZKgaFofpoRGTwFi287L3gHPuNj2MGUrdjlRZM/boAmu3kA5bBc/89bNG/Zns+
 GnLAHrGkyE793DvhWGra4NFyVDNFclumumRY+qh7de9pnyM4sdvroT8vQCJV/hYiiBxWP5TJ1
 Dc6ESemIH2NJfQGpJpIv35yYCCFFNZOaA+Sc4p/eTf+Rsv0+LiOyo+Uu8MFFTB9yWQO6wYKpV
 hehIMemm0PD3kYXCp4j9dk15xAohpP+7FsM05MZjuVxE/BSZ8IIRNlV6OS1Rv8yrPKpAdESZN
 ogpEf4U81pYfrbx2ppMvjTR7JKjStV3Mpz4C+yvyjFXGuDICcm5ScKer4gCEIbuKzo3lH+jnW
 W/O8tg83Ylvn4XFMQHtPS6BeM4GPAgaI1byIT6clBqdO1W6Vmj2Zyfg3BXH/vjO9Qz84L5aY+
 PQr6qTb+2kseVHWWcoyoETwMSAyaZL5JOHRSkA5aFyRUHnJkMF+/FpC2+3V1MiwiJWKrYy8mo
 aeL3KUS9ZgrUHLtfFbvDfP1cNrePZMBw9kr57kQh8Pj4b+/kmVFb5GRmrtYflJKXrqdYKsjKT
 qX+LB/RP4cKhkF5v1cote+rt5l8PHZSZtSWqVMskBwW0ZrLDGlzKgZws3sY+XSNdJfUqDoVrN
 lQnSd30MPWdVKUBFc/gReNlEO33Dp3/5PBGt/r5nbtdHW2RTdETJkE5S1Ub5sptWMhqVt05RX
 gMiLzFIMhzkyxmEEIjkFLzjq7j1KP04oPRz14cwDPjWM4EQNhYrqJ4lE5sTjTFlDKOz+1raSe
 sJAmJ51V20as83JjEMFUpbrkX63HnPCzq1HU2HMkRYSMuW4JLkyKn8CqJPLmB7gf94nwuAaRq
 iRwbdeeQEmESekGHifzVOr30aVlqKWd6hd7YUquBrn6abcxMxAl+CMtRURF4YfdW7fwrWFbPn
 Zgudg5Q9wFt3xw/lh9r3WpoQWH2dgRIjequTphmXy6pUGpyQDuodTCyWHPt8MZw7jRhUkhISj
 9JW5i5GgYdPZ7hQxBFM/IV1NbVzUaEBVpFiPJwXDPzJfiKpQ+6HAU4Jm45r6SBTg3kdYBCriN
 gz9v+6QJx96Flaz8c7ENlRJ2E+PUwp3+DFfHZh6GQjj2Bt2i8wybayKadnhcDe2h4Ioc13W8T
 OCccRnPJo1893WkBhIG8eeXwz7EY4DBGyn9vd4KJyNF8aDQMX2pbLSHBJNSTZiGy5YVBUxJdz
 8tkLT+GnXhjjQlW+9NR2yGoGoQykV0BJpH/woue1i+COCooukB1pD0vEWPu4VR/ZQC3K9zjY4
 +YPLJr78bLvsVlV4/piq42xwNEc5e7wc4gQE7PW0+sGXXsZqVAiSbHsjqdRu0J4aB4V7lULje
 6mpUvtcwOuXprcbZ3ztYQNsM8QkUc/0d8Xob/hzFuPMB80L0rsyj05SERnb9OnyclrBm09c8Q
 6kFLfMjjVi0cxGPfk243y5S/tunTL1x/1butYB9F+0UWDgqB1lwx0q6wpBfPE7/cGVTtrirrE
 +Ir76fg8/dhPuOjJ2TUcw/eIoyZ8Xi/8AS003sXzRsHl1d1l+cScpdTQ/gTKCS0VsZ3XyJY4S
 o114YxRsxIKTWn/yRKP9P7kL7H1zGdOySySLUwu4cD5rH66kKi/ctqNqgtwIy/V00NFPFccJZ
 q6Y1loMdicI5ChbMsMPwoufH5gn+iPbbJtEf13TpYdpD6JMQMU9j8qsbx5qg12k+wQx00XwIy
 QawU/mjDqo5sxjQSEqV/Byco5RVj/Jv0/kx0p2Nbg8F36aUtKU/hJ59mGYmWd7RHUSjEfPSIj
 eyVaV40cDmzX5lTFkmyBgplrvtB5t9nnthHElLAcFjeLGSzLbyIpFFjniQ5qmeBn0fb0+hTUd
 xOVXQmRLN1s3PHJfH1pDwJpusj5ixzjOIsG3koT19X3Vrl3tch3Z+G1OUD8sgjkgzbhrm8udT
 jAHrCI/GM1GimKkb0qxCdDUwTzhObf92Z7Mzh2GAloQrvmqqEIiLhE8HafKBUOK6AEmPOOJrB
 ROwmo2ocO3qVxVMmIxmTZHhQZhv+NGY5WITFjdAxcFFnqQcuZArKqakYxijCi1rQe3Ubjqznn
 /YsJ5YSMhZCC54S032fxKC8YCJZO80Gb7ugoIkCYfMiJJ7ke+CHqb/n0TLQYryN62677E8OlT
 StuyCxFJBW+FBcwJrTf7oi4wafa7XIo84mkJwkVlMl5rQ8xes/QF5MOAuBNqJyjFJAHCOg35o
 XTWgN0tTF76RyszQBl2izEjP18c3VoTnGFG28DahpRs2vbO/hnm2NJx/pCPxlzgiafi3RTqG9
 RE29SVwamlMBYiBnNiIr1Sd7U03d9eME4t4hh5OKGlQQ2ACVQ0kVzBe4GyXDRe7Nc1X7KCSyh
 O3h8QnPqZSTFpLpF2thJSP50GqEMYRU3Gt665Yjv7AMI5bHFrE6blyDJPXX+odlpGItdjTdz6
 SKdCiq7W2ATZEcd2xsMvdLzV3P23dFgEkZE5/XOmpjLmsJpEGCZVr31gGdj7fkTPQBbrBpGZV
 3vqgiQeXh0xT6iJzqfEw5zyB96JYz3xszma/k6qmvs56s6IhkamEAPAmymsZg49L3MGnkbGbP
 cKrOtFkeZINbnumklyS6Na/jy+cdbw0msii4RuBqzPCm1Xi83WFRI7apcetMybvMHxsYe2gcM
 /7uoOrnj+VlfdhuXNmzSjDWgybKPqMapnDOaKb/20OMAg/OfUG6dHv7ffGi9JYzRpeNMrq3QH
 G0+LIxpOc2Af8w5GmosyYKJgBQbmj9DqUTJsWp8eipS33hX6QEHNHOycCYufEWY8WxO1Q+2dW
 DkhaZYJqzDCIntKE6StF6n1ofzJ0uvkdYIM7DY3Ktaig2G929X/KPgZ2ruWNhfYjMxY80OT1q
 Xiz1LX1wNCv2XmgPO29xOpH+VUVKNUKsAjMo62XGAf7gx+XCrNOG0cMpZRLiE8dq5DgaOY3YR
 qBI5g7JuvVI2FodaJAY71vrgNBYjCNppGsB4hxXQud9Bdt1NGNvGBFbZBWR0VzNiwpIaPDMDK
 Kos8x9BL0dHi/lVkI9e0UJ56NzRbONMFulq1zVb+dEo7W0L2GPh4J+uREznNu4aGDISVWs7Oa
 7DzRTUxkbTV9tNqVt4O1jqxFPhkXyX1Uovjuf+/Nv6vDCrL088GYO3BI94ctIz+vsBnOCIaLo
 Vo6Dm20urFwiohaIVWYYI3nBBQizqIrn8+r+HFhMwlHE7uLuxsbU5+7Cxdglmdt3XJE4/WrB8
 AZA2QNxd86GMByH93oCba8O4dRzIs56/mhAAKZqHECxwIvd+GMpNvefm5Y8nX7+MT+Opt6IEp
 ea0qPV12EX5D/tFEYuMFFMowHp16Q0U5HzvQimWiT6cPIBo63vdVziPpyri2qk+2bRRz0XM7S
 tVA3JytWYd1o/WSRK4xvsu8xQuok8fawZWKk449jzI88z8PHInXer5B3trTYxDyvuEYf7wJly
 +5mZjexSGGGPN4ObacaTBJrhCB9PrDA95FFelrFEqFVWklgtpCuCDFC0hfvS/5QzOwHCRgLKz
 uDxOOeH7lMM1J2rbc+dWaROpI4vpw7rEbVeTg==
Subject: Re: [Buildroot] [PATCH] package/python-setuptools: remove obsolete
 wheel dependency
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 05.12.26 um 17:07 schrieb Marcus Hoffmann via buildroot:
> setuptools removed the dependency on the external wheel package in
> release 70.1[1] by vendoring most of the wheel package.
> This means the wheel package is no longer required to build setuptools
> or any package that's built with setuptools.
> 
> Fixes: ec052de2fb744ebfa3de700b0d7a900e509cd660
> 
> [1] https://setuptools.pypa.io/en/latest/history.html#v70-1-0
> 
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Applied to master, thank you!

> ---
>   package/python-setuptools/python-setuptools.mk | 2 --
>   1 file changed, 2 deletions(-)
> 
> diff --git a/package/python-setuptools/python-setuptools.mk b/package/python-setuptools/python-setuptools.mk
> index a74db0e592..350eae2d62 100644
> --- a/package/python-setuptools/python-setuptools.mk
> +++ b/package/python-setuptools/python-setuptools.mk
> @@ -12,8 +12,6 @@ PYTHON_SETUPTOOLS_LICENSE_FILES = LICENSE
>   PYTHON_SETUPTOOLS_CPE_ID_VENDOR = python
>   PYTHON_SETUPTOOLS_CPE_ID_PRODUCT = setuptools
>   PYTHON_SETUPTOOLS_SETUP_TYPE = pep517
> -PYTHON_SETUPTOOLS_DEPENDENCIES = host-python-wheel
> -HOST_PYTHON_SETUPTOOLS_DEPENDENCIES = host-python-wheel
>   
>   $(eval $(python-package))
>   $(eval $(host-python-package))
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
