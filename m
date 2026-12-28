Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6826606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 11:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F095S04c
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6495180BA6;
	Mon, 28 Dec 2026 11:07:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wcTHnz3fpY_f; Mon, 28 Dec 2026 11:07:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6C4F780B99
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798456045;
	b=FHXFTU8N5aJTt69lAsG3OhNBBuu39rD1CtoETQtLf0otgsDmwZ/MpfIHCTYy3ljSok//
	 DwkgCHT/Sd5jkadtUVL6HBaecV+1zohTGhIpfDYMKSFGD6EtBADKfDWBfz2vKI756lSs1
	 NlI3PMYlIKmRVSwx7sNzXTc7l6Scvn+Rci6TEMdLWR9xy05wntA82AE/EtKShaXbjOgoB
	 AgWi27xaBRgzSrc0YGDKoJfud+P2WllIO/wwud53TrwmyMCMcvVfDKVoe7nH+IDAv/cjX
	 YGwJjaMnVr+Loo4Fg84sx0FveCfh6tLNsJ3E0e/4rUx4YQvlNJa6BnNrj19TpYFAxMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798456045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=z8LxdU6BqiGzoOW7p7Miq6OPCR4GSnbnJYuGe10O6d0=;
	b=fEVwM3ZwA8DD1l9JTCOcLbZi4FVz8zJ9oZtEUGgNncJXLtmPv7EQLo/EAxt5HwCBONvL
	 HyqZ9mymOzOeC6Zt0gEyrXtKhBXRpsVzu9F0DBGUeDShD4f6F6C+b+xKXpEwkjrT0rC2V
	 vIvjYR5Ohrm587ZuBVc/S9r7JVZLCz/g0mtwun6ztKtmniurYVxsdUk5TVq2b8nwp1B42
	 KgwFDmiTwuw1a/V/PMVDRmiEdkAUFyl8gb0xh1S0KEslqoDWfAkOhkmWqBbKKeZXGSGw+
	 cTmZMQdggl5ZvKq13F6ePgnIYxJsaHI6fWiwyzkwBqNghwwXgDHoxItqcmstqvYrDIQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798456045;
	bh=z8LxdU6BqiGzoOW7p7Miq6OPCR4GSnbnJYuGe10O6d0=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=F095S04cpRORXP3id0gzzqWBKe9on9DSutZgsIAZWWTwJfIwk/jFlhrOdyqDvnXJN
	 CtKOmgH9ZDNnKyGJ+t/s1NIAtcqYM3/H0AEuHE6aVVdob//91AddoAkng4R2KkJI7c
	 EUPHzONh9oPhhCPOV/aq6MZTu/F6bsVdxKba5NmAO8HJWI1G0AEFvKRIJmYeJhvrYw
	 HAq/OIWHDKYi59wUOsOCE9L85M7R66paxMK9Eit6FnCKWmMl4SUzy+I3Bbhfh7/yvq
	 wZ8Jc0mk7WqirRUWx+ZOJPO5QQ0o/J7dl83PJVXOdcjyQ/F8HwsMp6wuEbUmtSUpeh
	 48mnVvr9LJmXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C4F780B99;
	Mon, 28 Dec 2026 11:07:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3644743
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 11:07:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1B4D5400D6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 11:07:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xg8gtRg3cPGO for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 11:07:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D4FBB400A9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D4FBB400A9
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 11:07:19 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798456037; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:dcs+L5Yq3GXUn6e9Est+4DAQXMzm
 UDoFRbZgj0uvXADGqTtlT60hjRmSQk5aL9Z0tchIsOVQ//XRSk9S7g2nduWGccyRwZDSgQFIk2S
 wX8DFaNQaqnJ+t6Hj/PHcXpnKyEPUD8SZLPQdY42m8UHIhfFVmKXU/HtxuAbtf8GxemDdzwjawh
 crZ4AgPce8hLY/vZ50+gUnBvSmL/pgMiRWR7i6ITHmqFx9Gj5PG5Aqwoftbq0F7qfzkc69FG+6c
 znCydweHfR3msS93G0COPR6HCmKJrc986vAF6UIPSttIJldI1HO4SwOLGvUF1fa0Nhf0Xm1/2CE
 /s3ZmOpR5ko2Jw==;
Message-Instance: m=1; h=sha256: t6j2s1ycBeMJhpeEkbKbuoaArbbcge/3LFs8Ud4hCyI=:
 sMhpElDWVyoYro0Wf2sgf4lL2b4PUW6o71LtKLj/yRU=, sha512:
 2+mZ511xUb26mZeh6KIpkwgwzX0rnc3LTcum281YFwFzU6x8qTjslP+tnGVc9zOYgusFfTrEeh9NT7Y+gHAH4g==:
 KYgbBC+H9X4PSRUCGgu5kptLG3blxMfzJ9ABEN2Oj3bgJRDmCJuqYqAc8aLHbCuFf29WegcittD2GFX8d5j5Sg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N1wll-1ySilw0q8f-0113al; Mon, 28
 Dec 2026 12:07:17 +0100
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Fiona Klute <fiona.klute@gmx.de>
Date: Mon, 28 Dec 2026 13:06:42 +0200
Message-ID: <20261228110642.227694-2-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261228110642.227694-1-fiona.klute@gmx.de>
References: <20261228110642.227694-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:YJHe4OpL/4WIDSX46F8psvRu/ccb6qXgvAUptzG8y1HMZ7GbPiC
 WtxvqvvRXxfb79TBAuIIOxvVnX3PdNVHzhkJ4XL6MnYIXakFnlKzv3iB2vrkWjYBR0Dl9VQ
 RlWYcRWvN8xc5+oyTTRJcvx1VwOSvra5WD6oTpZTRZzHPiqpY8t/EuoY8a5Xmj7apS6mdkJ
 0SgsiyTyBaEJEB8vYuQdw==
UI-OutboundReport: notjunk:1;M01:P0:f8jQJalSkxc=;6U7yOalJLFx8lEJUaEWZF2LNvXM
 99msbuVSj25CzWl+GlQd+lLL4NvWQKJxfSoaLLG6JvsDVljme5JDUE3ZFUx0tDAcz9Y5l1bEe
 LCREwy0Dr2YtkfXw5y+GqE0Zm0Zo3njZnJrHamfiofFSkWqMjUIKRhuyPE2bz2JeDx6G30TEw
 RT+9X6f5wrhv6NUEwbZmacHkSsT04LvzSOppBnp9DlchbJ+OggG2QdGt+GMzzJBNH/c+NSjsP
 IeKdiSTcSm0cQse06kaVD4z3ccFeUyPW3EDW3uHWvIJ0ckvie5yg8sygyYSmd/AYUWrc3Dzx/
 PDxEmrpRhukH/UjTdx+CT5LDQuejJViQJrOCQhJtKA+TWSH7qiLiLTSZWStpPNYKRLSiADW1r
 vx2pEJCqMiNDwkWAdQCBvRGh2pB9MOf2Um62nJpUoavGjmkXjS8b6WU6viewyF+LuG2sCFKSG
 kZcoKeOWi4ePB/IwPlsBL+CILHOXURnuX7t0wGafRnFPO28beN9O6J3//7LkFqqQh8qTQrWFR
 VgQsAWWwSUsqUbhTqWPulv4XmuosvChzjPrXUNMc0y+eBd2f70AP5ZQ62SDv4OZP6uHgPTQK1
 SX3oV6wen6jJ1sgvkQEbAePiGWzv9DW1M79XtODcwWXFY+K+/GZifZSlxxxuAiHZQdqVxOQki
 RojZxsLAFOvuPpVbC5+fmNKBJjuNRTxAS2xf5mpFdoxxlx5zFCuVEu2ayDdX6SJ9ywip1fkFa
 CcTHw5+Ok2kxbg2p76vGsHee6lvcMVKvduCXg91kWUISrwiCDIyjA2UyVdJPANqbSnaBwbnd2
 65LgAWSTzWASDsalop6yULltVFZD2LTi3DWVB9Qd/UfpQZy5O+JdBORhixP/r110rI5TdEZKc
 K4tlaKUaldrC1WBTWZQSSZ5G7bGsLsnEjpSDsS9BkY7Zje1tBpUgzhLs4kYHbUuePg3ZyZCqu
 muCx88jy8BR7s8ijw/J6O0+h1q14p8hAwHw2TIztg0hY8rlgx1mKygqCOFj24Z+ymXhGkxKmJ
 iCJjVomgS+jRJZxYRaq2ZL5e3GpWVZzk/M8fUHNAea5AMPNk6MoVEBGZm/J+x0bBg2tZ14wLZ
 NMRbIHhAC0rAWinW3MGVYIB/3FMLFblYof2hmvSLptwgMJi+NYi6nLdy5uZQXA6OGxwHMPgpx
 DdqhK/RQCT9CjD1PdgrTN5ykf1IP/3mnTjeY7eBaG6nXEnNFf6Zkb+0x2WBXVNOUDFX1IIF3H
 OuHN2v4H8ufhlCJb8k9Jl9ArLQstYbHgxJhjCiXcPWkxoQjGeYqaQx9Pivdd+ym5VFAQIx52R
 ph7jcnE/AB+1yBFxLBcyd0JdIEzUGwWYSWAFSIff4059WvXkHtmG4T3ZraFAX0gVvChbR5eMg
 c9OZUVJPHmorSwhfV+u1A1y4AOtjnaXcLZvZQlY0fwOl8c0Pa+CEcW/9ivToZWzD55FQsuv1a
 oWd0/1KQqDzFCFnqP7nCQD2RDdaZD1kwPCAZZ2Q6A1oqf0yeWpU4wc9Ij+XBJu/m681fh5n6C
 FQsFuMBRSLTdS5+2nihgzNHk1YnU7/r9+BcZQEUCk6EBKhZdFswKFIEUazJ+gVIa+fsXRLyWL
 7ivPAsSkvZ9WXrmw/z+thgCjaK7zAG0/+l1Gr4zWuF6D0Z2rYdXbc83ZFI3sTSpi02outbEDj
 zhO35RLdYKEq3b7e0fcMFRHkpdDCAImxNXXAE87XNUNft4CBqGEzJlsau8k1pU8zZVDy8d5Uc
 8vODm6XLDvB8tTF5KrRtPALMfYNc/jFZMGPgBChjiRbLOu5ek+8F0OFnt37kNk53sUkwvIsE3
 x0CqZzTOe7dafh6b/70+hhOQNAA6dMrxlF0RjyOkRDhNZOOZ2G6JlSPnv6VCmfW17hv3l1HwS
 mqV4FXnihiovE63Z8Ytv7xoh3UzyfpKtiKYAhiSZK75aB+0KkSHCxiUPrctQzsN4HDw8RlfbJ
 0YuTKdYhCWRc0pZsB01EU9dYhhfyPeSvanFmvjqYa5K/ezq+q34jvp0qTrArNkpMPYiBhppNZ
 RcfZinnViHhM/ARtWtLiOkhUW6XGh/b8ZAaTfVIcaD/7L8vWsD6VdFbkJ+a1vo7BEFfKz3KFB
 eqO6du6c4eE3VB1G6Hfb/9retPGUpnn6d3Jok7jMmC5QfMOj1PydSRK5053tdu0VPf8EfrSM1
 6nS03uRmCydev42vv3kmTjSzGHDN7qpckDp1/hrMVkehar619kSx068kC1HFw5OLirv5CgEy9
 h9lrrc/99K+O33kF/2+5fX3d6QVXPsMvM0eR5W5jN2KfiWHRGzXeK3SQMvdQ9gCefn9I2sNbw
 kARwTglxGOolnA8dNqaBSw6+xkTvyIA7l7yYeg3Zes9UP/6a5Ov77TMwN0NblfO9ObLt3mVZu
 1X8Wj/g0J7A3Dn0WdKW7Cn1i0Ke5xEIROQyzBM7Of6HjhQqBnWxKLqPzb0XE5h6HN7ONylNnm
 K0se5I9rVzO0reONoBC0p7voRd0a9WJ0q2elDpVGOFXbnTavfn4sBNIEmtyW8Ey2Fh+TLXOT4
 AoFfEzp4ON0Km18zemvUuyN/Z0dF4lciK3qIM3YzCxjzwufmwdW2B600CJ5HKYzOvi+m0z6Gk
 +0JOnu08697qkkdIOiDxD1cSoIC0V2Vbo6S8GS7nW7woAqZ6SpDje8kaeEGN1/CzP1Tqrrjyp
 XjShVw4f1UKdWWOAefroBs+6jQoHtb+NhbgEqhS+RWbIbo2Xo81ZfdHQ/71VpgKOzDqEb8XOP
 3BTebvH5UIQQToHSUQrOm5xdjBIZ2qLdPlweFeQAi2XHHUyB9p9llLh/po3DrE1qYFaPVIfxs
 I6bmpkNqiiBljrRBEnryZQ/JBbuwlae+hM8z1cgFx/D+as83R7MGfBkl5Vv59Rn4wwxjRufkw
 qAvt/pyygMi7/LsICBJEQ/tc7HmEA1s3b06TSPu7Nkg2E77b4UrLHFXtJnkQURGWLKMYKoFNc
 Dv2nXWy3J09NFV0vv4fTvRdoxyrp6bp5Y6E1YLlg9qMSOK4phRJuei2lBGIjJ2V/vQXcF4VRD
 e/aUFhQ/2UUbdp0ePMXUREI+9Cmq9h7JSHfA0Tl51HOhmvYXn4VjdiNBOix02r434n64yGH7m
 IEBtyFU/e0PZS55QuvnyVM+09mloy3sxSE1ZkZ6Eh+hubcRSgYxnlwjTxyfcPo+pW28KJyFJJ
 ZR7NNBbbPfsi8vXiLWOuv0Evjj+zplVdLdHWkrruPtvmrPpH6+xVM9rAsY3LffNMzxSoNCsNa
 4cKD2Wbly3cbtB4+M9iM/KvbWJCkpX13NhqW7enHBz+Hjxp0++yyzPSc1IFeWIS6iq7QVOnLt
 fvbcgFtyVLjqaipi21HWzByCvROKXdUYIOKMDhGOx70RS+mKMeI6YDrT3JTa4SzFVuARNrc39
 VrCxkJ2AdLHq3/5RJ1iizpIY0VcmKOwN5lFNkab1OXHbZMBpTT0Yg+3Qcni0ZbD/4wop7BCC4
 uNfesTBlOm6pqNUgP6RC30Yyh0euxIflKMDULvAToLpbKcO9O2gxuHeBppRmS8V96p3u0qvnR
 dEb1zhqSI76xRrFTso2o4zK+jDpTcH5UWMyeNLckgbkVwwxGC88zPDsFKINpJOzsY8bwKPmV8
 m8UpaWBuernppl0dyqIV7HDd+bj9R3zhJa3839VLCYImg/C/HEIckOfL8NFvT3fSdF8U0WI4l
 QwRB0GciYUvHDv4GBC/CfmAWHZdx4MNOKiIKHSFtmLFDLTm7/EQ8ed2OIcAaJegmN1vB94zqr
 0uh7qGXz1Os/6tscLzA2GLetUOGOK+d1TegMysK17ukS7vVZxnJP2IAhCudo00CVCHHJjT21s
 8tF9y7bRSF8sYsmthU9mvGwhUePQkYvLtTJZPvgPxkWSMjTeO1io2Vksx6DqlLcQqJ+wkCqwl
 xF1XNGhN3U6UYU7wjlW1/UPPSvlaNFJn0uYCJWsbADv7aZN34f9FSxDJ8z/1fcpIDGVwnm6dF
 hOuoj00CX9iXgbDeblNxoKEtURBIjGyc0QMHifdrDHdaVc9xS/XuX1VzJgp6vMlwuwisG/CLg
 H+JrlDdw1dHlFZEw1f6r5UsSPj3e3CGnDJJdLoZT863Ab/Qa8vQ75qLNFWPgjMB3cUXCRlXHf
 bSL12Vy+n3kQejZfyN/levPti6U2k+JvBbzIoKnkBJxcdf8AuS8KC2o4roacJcu7hr4g0Mjgc
 aGWKFmv3Hc7A6iMMI+WJMJEMxHx7KP10CL2WfWajYzMucCXb45+OIkLHTPqK5hu3NF9EdVLtz
 uLnbYSx+01U8QkXMRgwOgWsOW9SIVJGd+HakR0J1jEs24ZB5B7TFKB2XvK4VA3YhgM90a+tcJ
 5MRnqQ67KzmxYntYwtxbDwBnux+NE/Bhzb1dKI18y3B5NLsdPWr/rv9BTSzHR934PwLf+Pklz
 1PjzYUoZ0ulabQAYjRHjFPLUA3381DCWWrlhGh48A3Jev11AxbXtycpcYMzQl3WtO+XtSgc1t
 Z/Jpp7339Ig4dprdDWUMXphHHF90PQ7vTKX7WMOmfme0gv+bhPXxFBoWVJz9kymqE9tUTxwaA
 OKWGlIv1Vpzm92kpVUbsyh703aZGUsgUZKQEKLRXasR0NQXsxaK13oqsdpezHU3wtq6ZIKb7D
 wx54X/Tl4Y+TX30emh29vXPwsMheDlR0CdYd88lLZP2uEP3hBKB7Z55wlOk66Vpc0mnjB2Suw
 qBNsNE3SwuFD0yYGTa+TfmsBR5V15tAYsHX8q/z1fvICD362x0qImoXQWOmW0gpNSj9jCd4ZB
 JbsVL2UH9yy+lZnnA2ky9KbDb4UH2BAB6ozEfX2KLgscLECT/miUUoUOAIbQUGq8eGO9DAXaS
 v7DvVCcUiIxDHkN+axD5lbQjulrLQW8YXv/tkNHXJo5Udk9TOQfllVKhplpFFTfjsY3oCx80O
 O6NeDCK0imLibpmgaTE6LSC0roVZnemMh4FcqUdXBjAaTfaIb5VaxQb0iSBcpAzr785gK15zQ
 o22ppUUALxOr8Q27MV8+kFClwKk+CO6ZdqCgz8pBn/znW1ckJplul2cBmBw61AbXaLbJzw/L4
 3eAl3ILbQ6t+1sGK3OThj51ywLHBnY3AXttsffe39FIXyqZsgJpRPuXdIlE9BkK3NHQ27ScXQ
 MOoq8hV1qenIDtRhr/H1Y7wlHbXG+Wp8wMLjzE8PFGTYbuv4vzztdIslRhcxrlK4zJ0ht2Zml
 jeRB+JnlHben5Chj/kvae+HCfE3kJZbJU8RFxorysp/c/5WylPIj847vbfbeDHWJlKwym5LUA
 3M3e059zUk6tM7yySltFNvfQhpXPniw2NJ7pBjBJfoI+XXuYy5sTdh+lsdOl0I9qODdNWTkAd
 5JxB4qE1Gufyjit0pvE6ObYmeu77Yu+aA6p15lEkxXsLgXC6dhg6JozyCbR0oYo+oUDjhVDsz
 jvN4/ePpTgnHZstni+6CAHRVFDL0D2dahlPQKpG0QgpS7Fd+1+7UjpOIxbvH8Z2rDITge6xjR
 i9gdaSNpMnzC7rRj8urjTXgyIWdZ5T+WmS9lQoeO/gKdRZOLR2DwKgvZE/xfKb9leanNyeTjZ
 Nnf4CdvNpBo6TOXJywE/6JdGmk2ImL6asMGwHVitExQe5d4qtqX5a8VRZJ3fNAoXq++65quMB
 DiNRH413TcyX4xubDp0PLLcMCc+fhV9lgExfTWCXjvzYNanmD7uCxEitSQGg33yiEJmD5PsDy
 YUOomoZtgy3QGviFu7ApJtrUIjNjYCgEEgNLTOM3Oc8EtYeC9l/LQI0hYnoDR8KKGcZvXHn3D
 T6O1wa+Jj+k0UqmCwvwulxjjhOP1xYjQZHebj7h+cBeUPW3Qc9w2X4UGYJz0mz9laba0ANgZO
 CleMelXuQrc2dkgYT2dxvPOC+q/0vnDLsWNFa0FgW+OpmheYKu6wRP9YRMusnxihGpdPRBXVB
 9dnAgz1hhHIadSIrUTCG1D9ttsT3IyNVROgcYs/9r4j9tlwpv7hhputh4Tq0VAYP2yZEFIbSy
 3f/HmkQXaAGVj1OC06EPsgX/qPiFdFaPx9g92T553dS0MbsGKN56Z/KbFQkRxvGFZB+kRrCeC
 NVTUhNtiBsT36MSLOp2SDe78utWHL4F3wFs+z8NzPwXohjLd+qaysh5HOOQ7Vmk1TpnBdk4iG
 /Bwnsjj2YbQDYzg9baxtPYYJCLYgND9qRRBYJhQOcgAFWAeu/tzgBekJIcOhKT+R0bt3Fc6+v
 2INc4+n5kbUf4nywo/YSGiDpdmWochQC/7l5oPIT/XmPbiwpkGIbdidRQ/r1F6oXpQYj82fnW
 ROOcPpdpvFUwazytz8XamWoxdT3/faIF1TV5dZb0b2imdufpCd/bgZN/t6FzIScOD/d8TpDcs
 G48r+SWhIVsyBAkHA4EXxgvzcWMGK8qjyrbOnGH1Ks0XrTMf6fGG0DoXsBtU2/Qsj2H5Ga4w2
 ZspIevhHEceBVOC/0r7KOv9jmWTA8NzpekKnVE3FvepM3B35TjdttJbuIf+aS0Kej9vZ7hTog
 hXpoO90rmYhoD1RFKm5fFq7f9lhukqqqevI2925SU8sxJkIF7nxc76NxnNu3xHb/zBGIFWSiN
 EsCze6adUbnxbgu+2AJjDs9GznNw7J7LUvTqaP55vjGba+zDc00dc1mkgb1Ai1CZhmKeT9Asi
 gwFLV/Lq9c0CJlNg+Yx3JbpuJJpd7vZ/A995+xJfFfj6Yoq0GV7r4N4sOWEpU1S5pOe5hNgB6
 /am5rp6lZ3LZphiLWZJOcVvP+K6H5G0A0zbpJzpisB9vcHBgj/fQyvFj8uGboUGFGqT4zjzI1
 dflojjo3+OaLfYSY+3erIez0Frr27xO68+R9TQjPKrAXWOvX3m8g65xf76mvxJYI4YG6seu4/
 Aoh6ZpIkLwWKoFlD6ldh5SK30abFGPgV6gTNT2j7WR4fzIK6cWHMe4JZ0DFDXQXzn0ZBPaQq+
 eq+8gFrO6MqHVBl6Bdl1h7UZ+XbQzn3ri+aXKlihzuxXxhTrnj5eiRc1TnrDNoGtsUqi6Q/VA
 aGhqiU1pQbzI/ZzWPEKhbB6lXCyrt2E1VUT9soqcaC46mjxNtQh3w9P1JlYJA1GIRAlsqshuG
 zS4LNKh4Nm0/r+yq3nFT92aChQTQhxfxoSkZ8FzF9O2dzniyhid12VvQWNGJjFH1cP5DpkJ9s
 +YumCQfkSQcPa2LUFuRLyd5a4V1poRDH20IOEDCvxJUw1vJQQzyDkx3XHpU1SQtTubBx28KEc
 0/+aVCTgKXOYjCOUKhNty5DROyKMQWxvv+yvln0FXp/0HLnKAi1fNsf/Y+x7LAMJ7EDNS1oVC
 FTsRydkefAS2me113HD6/It+u2frZQZ5EX2SOtRdHzG9eStrUXYOWbpOCQJ/oomsYQ43YMXJD
 XfPuXZrQdLwLjsy
Subject: [Buildroot] [PATCH v2 2/2] Makefile: build SDK archive in a
 reproducible way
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mk_tar_gz function in support/download/helpers already exists to
build reproducible source archives, reuse it for the SDK archive.
SOURCE_DATE_EPOCH is only set if the build is configured with
BR2_REPRODUCIBLE=y, use the current time otherwise.

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
No change since v1.

 Makefile | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/Makefile b/Makefile
index 88e0f7c602..330aea45ce 100644
--- a/Makefile
+++ b/Makefile
@@ -629,10 +629,13 @@ sdk: prepare-sdk $(BR2_TAR_HOST_DEPENDENCY)
 	@$(call MESSAGE,"Generating SDK tarball")
 	$(if $(BR2_SDK_PREFIX),,$(error BR2_SDK_PREFIX can not be empty))
 	$(Q)mkdir -p $(BINARIES_DIR)
-	$(TAR) czf "$(BINARIES_DIR)/$(BR2_SDK_PREFIX).tar.gz" \
-		--owner=0 --group=0 --numeric-owner \
-		--transform='s#^$(patsubst /%,%,$(HOST_DIR))#$(BR2_SDK_PREFIX)#' \
-		-C / $(patsubst /%,%,$(HOST_DIR))
+	. $(TOPDIR)/support/download/helpers; \
+	cd $(BUILD_DIR); \
+	TAR="$(TAR)" \
+	mk_tar_gz $(HOST_DIR) \
+		"$(BR2_SDK_PREFIX)" \
+		@$(or $(SOURCE_DATE_EPOCH),$(shell date +%s)) \
+		"$(BINARIES_DIR)/$(BR2_SDK_PREFIX).tar.gz"
 
 RSYNC_VCS_EXCLUSIONS = \
 	--exclude .svn --exclude .git --exclude .hg --exclude .bzr \
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
