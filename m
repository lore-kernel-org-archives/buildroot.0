Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98813606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VPEr8yVA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6EB3881E4E;
	Tue,  1 Dec 2026 18:31:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x4yS2VBDUzfD; Tue,  1 Dec 2026 18:31:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E95E4810C7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796149911;
	b=tL5tPEB9UquhpUP3GFzdvw/44OUUQKikTjxYCNc0q9QqYgsLgAdXHzismLKpWxbvUscZ
	 7swhUXMCky4iPJxd2vX4uZ9+hXzz0mMkKVsBAPH9IwVNR9329+QKbukDbSpvuoJTlUGIN
	 nSODom9ah7j0U5l2g45eLFLG9EWfqHsH+2zEASIf9e8g0JweVIr4NavjuGXKjZDiGnRA/
	 wnbUG/VG+TX1f2B6Hizgxv3yMvHdk9T0KrOzNMmsOriiAkXAo00eBC6KCzGa5tBX8Y+FY
	 erY4pR+qgja45fN97Qbmwu714/Ox5HjYsBv1CeUNR95zTQjRyzCIg88uwmWnb/cONJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796149911;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BnPkGXVR1x2KsQkMAUSw/IdCaiWYKjawjquCbNBw9BI=;
	b=Whv2O31xe+QeCKuBt2uvbh7AQtL6yYJDFzJz1UbVJb6wiHa8brqQGQlB0340k4OpsOsV
	 jxH4K3gahCc/TcgfDdjwNGX1lGS7j51FF9NK8v4TpChbRZNqAy98bFcvPj9D0gminKzi4
	 0BAWNdr4YD9h0Y3KfebS5O6rvliNq3Yg2VRDXNjHp9nam4shYMNkesg2y2AqlxP2Aepll
	 Zx00OsERB83eGnGQhj1cM2D4Uly/gyuSpYlMAM0St6SjmNwLvW3Dw1rNbspR8Mi0KD7vo
	 6KuX7fu534PLuWpOhlF5qvl5l0+Q/BhDX78KiMiDpEZXrtfLgrhWd91A7LBAryrDM6w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796149911;
	bh=BnPkGXVR1x2KsQkMAUSw/IdCaiWYKjawjquCbNBw9BI=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=VPEr8yVAPhV/RWStIOLbfr3djl1YTUquOE2bOCl8FZRm2N7BUhrDaPs/xaS15Xalk
	 V4g7TgQwAte2wdhcgwOuh2+HisYMlm75Je59yJLqCW43nEb/cVqcZiXG/Xs8fv9Joe
	 5/Pya5a10haGgDFqdN/XU+y89Hz56BHZ5Ex+97j3ObZsnpcVaE6h+tmAOYEu357YLt
	 aFaWZrSqidrndFlfjJapCPdv33HpCco1MgwRci2bu+mFXZcSxQAo0eqOGs6qfChXMG
	 8eN/o9kCvk9lmB7yDoilaagexIDWrblbMKGcx95hyXXO8qFj9VgTI9yPFKY+mPCmDT
	 CYk6RG+D6+tug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E95E4810C7;
	Tue,  1 Dec 2026 18:31:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F80F4E0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:31:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 011E9408A5
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:31:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oWSJBiwj9K0P for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:31:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 13A7E4055D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 13A7E4055D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:31:46 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796149904; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:PUme2JDioOSYjZDUN+8966KT3Ewl
 sdvBItov9/sQCfqO3Su09VAqqWzsxmPnqRSk6aqBK5BVK1h7IdO55Ph9QhwvQyyofLV2+0IgZEn
 nRwoxxr4IKwbmzp4eM82KspoRccc1j7MHyHS+h67T3Zvb0RtzJsO8r9AKfuPc8ZvZ5x+dQUVxrv
 hrb2B4OeBE1/RU/R/YS8HDSSM5RpWQ3mZZu1gkNGdRhaY7j7KeA3FH1g/bZk4q/qMmFZadcjIRP
 dk+HGb/efVymLw6aumv+/sUWhvSNGB0Ectu1ZFsyil4KCpLK/+xJItLYU+KJMgS7jGvhDwNdpfC
 07nDOJdJdamdIQ==;
Message-Instance: m=1; h=sha256: T/68wydZVf896isqpLBglmEMFxKX0fo4VInqx7DdC30=:
 GXfEo2PhPleJeyaeUu/8P74vudr3e5QMjpEix0vnASQ=, sha512:
 dBXlwqhsvqpVGNUhr9/p8lF92jrBYY8jTSOleyDfMqXyAaIsDjTK7O18SNC/hKZZnkw2bGryS+KrI8ue7s15lw==:
 Yf8C2C/X7oC6L4p7C266+g4iT8a25yGK2r4sgVaQ7dfN8HxcKKChdHyAZj7d72T+Os5Q4BnJz9eAJm0zcAdUXw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MFbVu-1xhq2g16bu-008EQ9; Tue, 01
 Dec 2026 19:31:44 +0100
To: buildroot@buildroot.org
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Norbert Lange <nolange79@gmail.com>, Sen Hastings <sen@hastings.org>,
 "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Tue,  1 Dec 2026 19:31:33 +0100
Message-ID: <20261201183135.4135021-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:dA1zD0ApC3jUkpkEyvt6ZjTbHmi8IR/DIgAPR36cvpnAJCwNVmN
 NlJPOEDVjeAAS03sULQrWeRQAEA8GtdwQ6BHkGXpIEeqm+lyp8j5SjFxfyF2RYDaUzkUFuQ
 qBunfUJF+CIoAr/fCE/rh7GwdlwZGTTddPXK6yIBjBxmP1TDlZTuNnaK9l3bAmEpC756oJh
 WkfNhYs5B+rxqJIqZwSKA==
UI-OutboundReport: notjunk:1;M01:P0:e7swlSfAQic=;ZHUKOIhLwrOi3GgaNR5/PyV+04c
 m9/FrCFxornEIVyuZjl3yFWmWjZfn3bh5zxx0NVsGW3Wy5UCzfI39djBPer7RXzu2f1bkBffw
 w9joTalz754bHmyKA4rnz8sy1oUpztxvpGHOA0PMjHzufb6E33+s9COx/LjlZea/I7buRKx2L
 IcuRZeTYj6AoQqkI9rfT8KIS8xjX7cmmChLldaoH/MdqaSRFnQv0KPLol/EakyetPCliR5vsC
 XQPINtQXfHfTKhHM0bzdjBQ/hBVtIKPTqcFc5onm+i+QB4mDo80BfNulJtbW2KaJ7ofvDOrNv
 5rim8oIT0buEAqrUdhnX3qXaEobBcwCFb15wUyk+Je9OALJz5LH9b/Zeok1vJHp6UkUe3l7Qs
 U4j983DqoMxCEJ2iXT8m+rmrwoGjz/ZhoRVpf8aTb1TI3H5E9/9vzFyjiw+1D5STgASeKkioo
 eqgD40rM1gZPWeXBJZMJoPyVNu9iPep8tQWt1+8B8RJcgmvMZMlag2ztrwgh21WSCqE/Fa5wR
 8JuaRJBUGrnnDjg7WgspPVRV+3OJWOpCI1IUfxKpB8bdmTcrYJuf8r/g2xNDneL3RT6WXY06i
 /M/G55OzhqJfXvjgzmPl9X6n1wCD+f+Shis55n0x6Pvcll4tiJHmhbAydKqRbig7UrA7DLYt6
 bVLvs2ouLZ8Ktt+L+gDDPcxmKqeiXXXIed56On4q/3kYaZ4Qq6Q2b26oHtvJ539ZgmJvjpALD
 pT252ueiaStgC2E0m+AOPWtJRUt9V8bX0ZtEDmxT63HanGpBsROjfyO3yr4TxRASBlz13y1dr
 ORKDE904DVj3UZRGDJmfY0KB6C4NmglXZUYsc7WFM1VlddA7cTRK2N0qOYe7Qc/ZjAzALy7PZ
 NOKOLEjnereNMzD/JROhOsBzQ2w/WAKm9P9pMaoNIz9CId4v8ND0LvU2Ya/QHPFfl8T6Sxvy0
 FwDQuv3fHOnnKaGG3eEPssgG0lPyPg7yh8yn3F9UxLWy0bxp2ObI3whL4KLtckTuC0d+9atEm
 wmPTHK4WaDHezNra93DIvq4gruWVPpTmzf6mHNQiOxWvg/KmHqFs+3jdzUrqimMOA7RkVWfMr
 VHl9G9uR16VkimshKxwJtA0KBo3Cz43b1bddmSotu+mQYGkZgUTJrpO98/aCh3JRpIN0WFMgo
 w36yKGGAWHZSwzdPoNh1dGACasy2OE4rosF/VcpfAOf00VDJgVakAmYRY8h7T0PhGE6nlNWsZ
 VJDK+ltIJXLGY46ZHHaimCtVNGjQc2my34aPVZK4Tt+FTsp54e4zyYWrZen4kcXxM/HTsaE0B
 QAGJ/gdTKygUy5uefVHGo8j6UDkr+A/BcXaVDbuLiXjI20wojCOHZhju5EDzLdule/SFf92Mc
 MKlcVFarikELzVl4zAJZ4IejvZ50/eJ+efijJxTRxpUna/Vd4cFQ29XhAxww0wZovoNvjX3Y+
 zSCHZ3VC0pB9E07Mnw7PQQNn/2hnzcqtVuAeI+v2eGw488CcvfwgfH4JD0lmwksg7auGQzO2H
 mUoNe8voAzbamfAnyE/B2KMw4LYc5rCFtV+z7o0fHrNs7/cDnOLIEKtmkBQdWc2y6G9dshWye
 jezckXQpLJfXiVSLtUrtkrdIIY88hUJG+WT8umEC19rdgEQEdVoV/jMjcpcA0SPGPLoR87pcT
 5rR5oDqLfe1yv0vyYJm95MqbwEsggBiWkWFeZXCVEn7gnnsCrqEM0E4JXbS9NJ4MybSU6Mwfa
 yhTVZmPOyTkofe5gFezURhtcB2JfZO7VH5eO5rLOaHgWxFDdiXB6KDckmzjzbJb4Kx28bA8JS
 8q45Z6wmTFmt7dxO8wcOS2XMZp/PyF2F47AMRz2m6bFIFcaNc8AGDCRQKPZUvLVd/8R9Y/0Pb
 k6OGxB1n9iAWOEW3LDFStRuN7EEnMYmqkDNsLVtzZJmDQYhgMLCStd9qtQjZMok5hvZavmNzs
 3wjWavjoozR8kY9bTbwyXRf/wNPd6Z8jd23PQKekywvr8HyEkdZQxDmB+SYAf4qdLdMzsoh9G
 PwbR3yiNCU8ChfXmYKxe4uoDtViCOuQJB2ord5wTCtunY2xG4Q8I2bQbssTvZs3Q5JjObkR8m
 1yzBEghAOaUAnIknr4ICftIHLCpEH7MK7JOvaecSaJULA8/m0537fkqb2iXIUuP8JarRfp4S5
 HXy7lvssXKbr0KLC8XVCGu4Wa3uW+VGycdKLk7s/JQNiRxgNetg0uaiDunOil9p73iG62KNvi
 bKFJvjAtmFOQKIxHPH32AhAnrvRDjUWFrCpmrBnjTQSsds/6kuGWjMHsvXhfV68nfR1V9DxWI
 KRjRekwO1gfJwWLl5hFNSabxuDDtqAhOeCUOYDhDVQpzH5ntgEwHorJWwnQvMBx31lDUlOth7
 B9cPJ742RhFP32jRfLSyhapa33k5NOImb40jjqAG2u4UfUZz6Jbo5VHNh/JrVIHT5hzhtZEmW
 37I1HOeFFSl256dxAUJqWPvUiOSOfWGuvV2X9HLECPwKEeTce9UxpI0yN+YgMwT+rEulUVXyQ
 WGVJtsuPcCupZXmHgtjVpZ/1b1stZ/Kcw4K8L1YNn+y3MImFMmWNcLuTOOeBtUkRx7PsCKLmm
 UN9kiObyB7GJrJFndovUnswc6Uf9L0SEZd4FewvK8gufQJeHIg/zm0N/A8avy7S2yMqS7C8/C
 oyJ7lF8/cdJJIAIjDEWHeq+Hnu4FbWubRaKPnkuJ5ww2yNM78LY4m8WD0L39B10bQ6t34A46l
 fbpanMNOdkoy/rmSy3lxkurSJgA9YN+BfYCWPHEoPTHCuKjkdCLlI+qHx9P21lY42yIDbznCe
 zV4k5eNtLS6TkeXawL184QoHe6yrJtPMnvPixj3LZbHJnuInaX971gRfxp4ZDgBhm58m61rH7
 aVSOiPqf5shIVwrp/RPJ700NPdUX0EJeORRwbYNAdczSMQW3Lw7h8WEm2tJGjTgOAjFwzZ/Of
 9TpnQowIGu6yCShohiwgsj4ab3WCZGNcfhyySDbZj/0CXKUnlB92CYHnV53q+3jNlBi2gw3Ci
 s4PJEGf/YzzNH8hUBmO7t9zQCUnnPpa1f38fsb8KoyM7RsxFPsvQMSrs+1AH1TCeaC4/b8NMA
 7ILYEJf64Zd2Vpt4ubPWZjAtWWc3fz4JDRWX5L0BbhNazw9FC3wjde9YsL3dtRyixUWxwA09x
 nyv3/iNjn3DfGacqx+rjEOXZNLxXQUXJ7CSXr/z8TgfalymCo7nFrLL6aycspq79ffpcDWeVx
 dZq8pi6hrZ65AVrZqkByW2y3KHzpFIA1npc34bWk8efYNk7Cp3uOwwMz5FwiT46sWHKyYjycU
 e6D11qw8XaVo6Out6GyWXyy62dw1IwuF7MmJE0nz8SZo9yknYbRRVZrONEPVOG+q/NOzxeRcc
 czMy8N8tmrVeg8VplrVqLCAyoAauoaiScJJsSaopHKgGChrDB0pJ6wEaQBpybVW7jODClZFid
 x9Ju7p0h02eIe5ccb2lTp8tSOaXlCLQSsYC1iOp93CZu3T7bJxVG+kTqOX6K/9blc/MVrD0TN
 a91I55Wl3bKKn7bHbs+gQdirucewtKbDYz0NPHGXJtfxwes7YXjEp8xu6sHuNRh56pyBALK6h
 y603dzdz1lwL3siC09aCdo3r1curU/bvk5uJH7TfXM3ozDaTSqN3vD2uduYx86l4hGmdFZ2Jh
 CwlEfFWnRQCJJOzu0oT8N12lAdmdoBhIrVVmDuLfdjMSkWiRrYv8MPK6Ei7W/DpHQD285Ne2H
 epP0CdGKnRe5bdGjnO8OdRjjVrmNSvkwfIkJHDIGJK13BWUer1JLjBtoL6gEjbP+dmvdtuX3d
 Qiy/CSC1gFNHn7I9g/yt5NCBpU+YXkfWAqqh3zZ3elOhijL7oIg1V/k6+VuDaSoy0xwvDgBNr
 AvHj9+JwUg/kpbj+/aSXNisFsNZw+dw2wTCvXB3HiTk2MrUmh+WM1nMFBKiT/XCzM56aJQ4X+
 niuXb25qAlw6h4uIRlso14oK1YZPlIHnLtgPvGFifCYHb7BzLFVO3T7APyn1Pbc09iMmiiQJN
 1JjFynOtnBSxNPn2yNrTREfCAwAMiQr7IFRqqNxUC+ShefnhBqUEqRWLdScxOW/AwMjnmdZYQ
 +jdnijv4tHiQHxqJectj+Ty13DjPfe+JWyJmSQcTSRLq2tRs0WjxbNYTRtJYEipH44qpYG25K
 LEZk8i0IWuAvvAd7UkoFDwEyjTAyTbmwbL4mESS61P35+rUVuFRtTv9iuCN0FhiD4JufkW894
 iH6IPEBDUmZht5T87Qds1X60vs7hJrWj9NzNR6Ll9+UMlotZmrUIZyu5/yHLwVlY8szczmevU
 IfZw13UdFRzvI8CrUwNH/F45LpZVyHEq2xzi9qw2t7jPhe7Aa2NYZpGWxa5uDbbVGi0N+uE/s
 SYDAwSriO73Uggd6jUt6ngs7XFE5zNr/0GCXuYctI+YnDNArgQO/By+G+TeW7UYe8oTSf8WUo
 RVqNy4x8tqkopedP0NLHvqJoeTbUfeanwmkY3NUwTtFL31X5EeUrnviFpcW0Z2+CSzKYdKYpG
 kNMSY61pmFFUegKOcIQwAmUMO1BsTmtN2xU0lcHlNU/vQyhSGrai1yyJguCbtxjpCtOXTrF/x
 VyF/tNx388q8RFIPUng72ltvSCSmz/RZx6UykwRZU0M8bOBZJ36LU5rrFB8CeRB7qyplGNSOB
 fawRUirj+CDvO42NToYPvPANPTFZKCaOomJwcXmJ0FALJR5thp6LmGd1EuEzvWHLW3o+9zBoh
 9ggd+Hgdm9Ol5nzk1zzS+GD94XZ/FZVKnVV+Fz8ZIbAUb9nYvsBUbDCh7CfVA1bnyNyp4X1Vh
 QswTzk5s6omX54VynGCUVkFbGa6t3fU/HdMnusiT8uHQ/jwtN1lNTqc0ey37850Ly+O5lRIfP
 pb8YYzhLj0ttVXvZ75i4vW5TqcOQpnZxizFSw0KLM3pT5OwQsCR0fYJxHyCd8Scq+j3+eL0Se
 WbgtzELQwkTndFHKF5O8OUqBJe/+z45gHD0lKP5d6nHeW2s497oiEH52MWxSxExRAELfvyyvP
 PYv+eDNzckJJhmRcRKmm8RURrGhLXr/BbUztf0renIdMHQrAu6KNA5oYJI/G9W7Tkz1RLcEvc
 MxUiuzksOP/6esQwhDgH2r+225Q7v7cl0heYEI1OHsGBIrApXB8mlVc6dfJnB8YGtmbFGju8c
 pC2/LGMgZMg99VIPVprZgQJT/tiNNV9XECnm0LDhh/yQSPHd631w2Q8wMGdZD0+4O25aM2prn
 uO2c/09JfNNxNmy34HHIzZ3l+iHFE9m787TRRZ8M9JrjC8ihs57w58ghUjsypMT+fnvecvXuA
 MvYCnWtnplqdSmhe4awHZatINm/e+RIkpD+nELdpDPrj2aLO4Weis7khJ/e8zcuTb7dsbXfjm
 pM/1E1z3Yyy/L/h4FmQ4v2vCgzQHGfQlFDyV12+ENDa7fng6KWSBb59LYDqRX4Mir4Nupqht+
 czMv2VfaQk0e0id/c9PpgSGY2IOpNdDgEmqv5xetohvTawEPyC8YltCNiABFc+52MDg31ykdc
 FgZmQ/UpI1MGnTerHXM8OT4O8YzQkO7W6Lz4v/cC9eXYeOr5yNuxwBjuetVL/ru87memC4PdY
 SXaiG3B5LFqT7XeiAmza6ulhuRwm6fGD5KAetvbSUTH1PhnOxeR7D9tbK4NOENCszJ+Z7DgkN
 4gPUwmwGu9yA+yvqLm6x2Rx25Kw8WmHmFzvRskSSfhmw8E4DlzlBUnG8C4tdquB6u10zeyRKV
 EOuAkDtsi2AQfgFHRY4Cuh5mw+A1h2BNDFQjOXqWZk+XzARJVyfvgluE1tuOCYYez+LFct2Sa
 uvlqT/ZgScTL2jYMIeMfLwBUe60uS/08E3HuO12pydPhr0B+YM3IJplTZZ2O0At/ahgWtMGxQ
 BRNOYIIoxDD+ZnxjsMYKalYsGpHb7exWlIF35kqTH3n1x6FxXc+cdypHmxObfJaaxxZqYal8E
 PG1SQlRUJfE52x0ShSo/MAY2w1JInasFrNBwsIWRBsznBByF6jB48xS4c5vxPDqFwYhBLLfks
 YzfDk6yoBEEqbMX2DZajWLCsbSo+xr4lVg3+qx4UMTVUyG/Vb1DP2gTMt//E/zNIj1tKI7rWU
 4OBmVfGHiSHURmVH8RRQaWxlUvcdwETp2XDH9Vl+u3oqlcObmAJ2WkCBqv8EAhyWWIXv/5KDF
 by6JgyrxR1UzAKJVi4oT+pc1KLUgP662l5JjRIlvgSTePTJU6cC+/iDorTXfOBRGMEqHHa5iF
 eXe/MePQEDcoGGTSMi1MNA5fl5aq19Tju9WrXRLw7hntN8A4Lr5X46eHt78CLHcwxMzLKYmo/
 SArpInLmrJSbTNa2kTBzDEQd50mrWfYxT0YtoZ/arIekIQ0GeDiGvGV5xt98CRxkAt2RzIxIS
 T73DFS1FDfhKtDEbUcdx0bhNnuaakmNA7BV5qph1ekrhMCjKD1t39UnXIJ9rWOxlpy/dwi3iA
 ZQQPnrrOMmrP5fHB/ooMfyCQYbijt379BsEL4xSUB5aLRdPVBwGd0bP2yWpv3A70WZWoryl4n
 7GASFlWzzVol53O1L2uSdp4LNTqsIGa4G5cI5EYNQmAljaj5GyjASKfTnQs/ClgN5JXLjce86
 ikMSB6dyF+eyC9wBm48OQ7O1LyzZvF4qe0J7FQWmHZywADEGFddIaBXMLnsz7LBL9KvkgZ+ph
 qFBxhPXNIih3xsTyUVO7tHaKzwxGONdqqpBcEw+41BzO2CZFXDDITZM7p3pHeOKJgXgdo3mfr
 9nXsDg+umgpHRmY95AiWFZWq9bvP+4qSQOnowCCATFzeq41wgn6evilY3XoOI7rq27SjND3MQ
 w95q1y6/C5R4vhjjMA+0qL4CM4geQ2pITzFUToeDcATlAfagWfN1Dz4bszhHkXLdw1BrSuJ1v
 y/3Zk8SrFd/+doRTei9e9dyUEXgl6GVYi28xIDDdUp9QsKjsHL60RDstihfqO8YkuJ2jKfU1c
 23JjoAz15KazlCrA8NZT3t7yxbaa37ydkquymJ9b1zFibyOmS/kxS6bkFB/5a7gUrhOpeGRzu
 YxhvNG9D6qPnnO2Jfmq8eHk4+BJmW118fdIoK/5iHAyREcJrGNzPr2gQ/rcSq2umhQU37isU8
 chgpTYiuB4ul/VK+rWzYZ8cBFgpqJzFma/drVScG+bikQprDhoA1pAusfrRjHfRGVUsb+eUZU
 WZfP4md/riSHJVX2trs33kIRCjpTenAE0eYH6D5MYZxFkNk3ypNKQuA==
Subject: [Buildroot] [PATCH next v5 1/3] package/systemd/systemd-libudev:
 new bootstrap subpackage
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

Some packages that may be in the dependency chain of systemd
(depending on configuration) depend on libudev, at least for optional
features. An example is lvm2: It needs libudev to synchronize with
udev events, and to allow using udev's built-in "blkid"
implementation, instead of calling "blkid -o udev", which Busybox's
blkid does not support.

However, lvm2 is a dependency of cryptsetup (because it provides
libdevmapper), and cryptsetup is a dependency of systemd if enabled,
creating a loop if the virtual libudev package is provided by the main
systemd package.

Create a bootstrap package for systemd-libudev, which installs only
libudev, its development header, and pkgconf file to staging, so
packages that need libudev can be built before systemd. The libudev
installed to the target is still provided by the main systemd package.

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
Changes v4 -> v5:
* Support building on musl, following package/systemd in
  24fab07c7768894b8ca53378677a5203391d2c67 (next). All the
  libc-dependent options are already disabled in the bootstrap
  package, just need to select the right libc depend on libucontext
  with musl.

v4: https://patchwork.buildroot.org/project/buildroot/patch/20261105131639.3779778-1-fiona.klute@gmx.de/

Changes v3 -> v4:
* require kernel headers >=5.14, matching systemd v261.4 bump

v3: https://patchwork.buildroot.org/project/buildroot/patch/20261030205033.839644-1-fiona.klute@gmx.de/

Changes v2 -> v3:
* rebase on "Update systemd to current stable" series
* mention udev synchronization in commit message

Changes v1 -> v2:
* set SYSTEMD_LIBUDEV_DL_SUBDIR = systemd to avoid duplicate downloads

This patch only enables building systemd for a musl target, building
host-systemd on a musl host has additional requirements that require a
bunch of additional patches.

 package/systemd/Config.in                     |   7 +-
 package/systemd/systemd-libudev/Config.in     |  20 ++
 .../systemd-libudev/systemd-libudev.hash      |   1 +
 .../systemd-libudev/systemd-libudev.mk        | 203 ++++++++++++++++++
 package/systemd/systemd.mk                    |  11 +-
 5 files changed, 235 insertions(+), 7 deletions(-)
 create mode 100644 package/systemd/systemd-libudev/Config.in
 create mode 120000 package/systemd/systemd-libudev/systemd-libudev.hash
 create mode 100644 package/systemd/systemd-libudev/systemd-libudev.mk

diff --git a/package/systemd/Config.in b/package/systemd/Config.in
index 91d7d20017..6fb4dfdfc8 100644
--- a/package/systemd/Config.in
+++ b/package/systemd/Config.in
@@ -26,8 +26,8 @@ menuconfig BR2_PACKAGE_SYSTEMD
 	depends on BR2_HOST_GCC_AT_LEAST_8 # host-systemd
 	select BR2_ROOTFS_MERGED_USR
 	select BR2_ROOTFS_MERGED_BIN
-	select BR2_PACKAGE_HAS_LIBUDEV
 	select BR2_PACKAGE_HAS_UDEV
+	select BR2_PACKAGE_SYSTEMD_LIBUDEV # bootstrap subpackage
 	select BR2_PACKAGE_DBUS if !BR2_PACKAGE_DBUS_BROKER # runtime
 	select BR2_PACKAGE_LIBUCONTEXT if BR2_TOOLCHAIN_USES_MUSL
 	select BR2_PACKAGE_LIBXCRYPT if BR2_TOOLCHAIN_USES_GLIBC
@@ -108,9 +108,6 @@ menuconfig BR2_PACKAGE_SYSTEMD
 
 if BR2_PACKAGE_SYSTEMD
 
-config BR2_PACKAGE_PROVIDES_LIBUDEV
-	default "systemd"
-
 config BR2_PACKAGE_PROVIDES_UDEV
 	default "systemd"
 
@@ -654,3 +651,5 @@ config BR2_PACKAGE_SYSTEMD_VMSPAWN
 	  https://www.freedesktop.org/software/systemd/man/systemd-vmspawn.html
 
 endif
+
+source "package/systemd/systemd-libudev/Config.in"
diff --git a/package/systemd/systemd-libudev/Config.in b/package/systemd/systemd-libudev/Config.in
new file mode 100644
index 0000000000..8490165491
--- /dev/null
+++ b/package/systemd/systemd-libudev/Config.in
@@ -0,0 +1,20 @@
+config BR2_PACKAGE_SYSTEMD_LIBUDEV
+	bool
+	depends on BR2_PACKAGE_SYSTEMD_ARCH_SUPPORTS
+	depends on BR2_USE_MMU
+	depends on BR2_TOOLCHAIN_USES_GLIBC || (BR2_TOOLCHAIN_USES_MUSL && BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS)
+	depends on BR2_TOOLCHAIN_HAS_SSP
+	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_14
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8
+	select BR2_PACKAGE_HAS_LIBUDEV
+	select BR2_PACKAGE_LIBUCONTEXT if BR2_TOOLCHAIN_USES_MUSL
+	select BR2_PACKAGE_UTIL_LINUX
+	select BR2_PACKAGE_UTIL_LINUX_LIBS
+	select BR2_PACKAGE_UTIL_LINUX_LIBMOUNT
+
+if BR2_PACKAGE_SYSTEMD_LIBUDEV
+
+config BR2_PACKAGE_PROVIDES_LIBUDEV
+	default "systemd-libudev"
+
+endif
diff --git a/package/systemd/systemd-libudev/systemd-libudev.hash b/package/systemd/systemd-libudev/systemd-libudev.hash
new file mode 120000
index 0000000000..c5f620b916
--- /dev/null
+++ b/package/systemd/systemd-libudev/systemd-libudev.hash
@@ -0,0 +1 @@
+../systemd.hash
\ No newline at end of file
diff --git a/package/systemd/systemd-libudev/systemd-libudev.mk b/package/systemd/systemd-libudev/systemd-libudev.mk
new file mode 100644
index 0000000000..b6c8e07eaa
--- /dev/null
+++ b/package/systemd/systemd-libudev/systemd-libudev.mk
@@ -0,0 +1,203 @@
+################################################################################
+#
+# systemd-libudev
+#
+################################################################################
+
+# Some packages that may be in the dependency tree of systemd
+# (e.g. lvm2, via cryptsetup) need libudev to build. This package
+# installs libudev only to STAGING_DIR to break the dependency loop.
+SYSTEMD_LIBUDEV_VERSION = $(SYSTEMD_VERSION)
+SYSTEMD_LIBUDEV_SOURCE = $(SYSTEMD_SOURCE)
+SYSTEMD_LIBUDEV_SITE = $(SYSTEMD_SITE)
+SYSTEMD_LIBUDEV_DL_SUBDIR = systemd
+SYSTEMD_LIBUDEV_LICENSE = $(SYSTEMD_LICENSE)
+SYSTEMD_LIBUDEV_LICENSE_FILES = $(SYSTEMD_LICENSE_FILES)
+SYSTEMD_LIBUDEV_INSTALL_STAGING = YES
+SYSTEMD_LIBUDEV_INSTALL_TARGET = NO
+SYSTEMD_LIBUDEV_DEPENDENCIES = \
+	$(BR2_COREUTILS_HOST_DEPENDENCY) \
+	host-gperf \
+	host-python-jinja2 \
+	util-linux-libs \
+	$(TARGET_NLS_DEPENDENCIES)
+SYSTEMD_LIBUDEV_PROVIDES = libudev
+SYSTEMD_LIBUDEV_CFLAGS = $(SYSTEMD_CFLAGS)
+
+# Disable everything that can be disabled, we only need libudev.
+SYSTEMD_LIBUDEV_CONF_OPTS = \
+	-Dacl=disabled \
+	-Dadm-group=false \
+	-Danalyze=false \
+	-Dapparmor=disabled \
+	-Daudit=disabled \
+	-Dbacklight=false \
+	-Dbinfmt=false \
+	-Dblkid=enabled \
+	-Dbootloader=disabled \
+	-Dbpf-framework=disabled \
+	-Dbuild-static=false \
+	-Dbzip2=disabled \
+	-Dcompat-sysv-interfaces=false \
+	-Dcoredump=false \
+	-Dcreate-log-dirs=false \
+	-Ddbus-interfaces-dir=no \
+	-Ddbus=disabled \
+	-Ddefault-compression='auto' \
+	-Ddefault-dns-over-tls=no \
+	-Ddefault-dnssec=no \
+	-Ddefault-locale='C.UTF-8' \
+	-Ddefault-user-shell=/bin/sh \
+	-Ddlopen-tests=false \
+	-Ddns-over-tls=false \
+	-Defi=false \
+	-Delfutils=disabled \
+	-Denvironment-d=false \
+	-Dfallback-default-target=graphical.target \
+	-Dfdisk=disabled \
+	-Dfirst-boot-full-preset=false \
+	-Dfirstboot=false \
+	-Dfuzz-tests=false \
+	-Dgcrypt=disabled \
+	-Dglib=disabled \
+	-Dgnutls=disabled \
+	-Dgshadow=false \
+	-Dhibernate=false \
+	-Dhomed=disabled \
+	-Dhostname-wordlist=false \
+	-Dhostnamed=false \
+	-Dhtml=disabled \
+	-Dhwdb=false \
+	-Didn=false \
+	-Dima=false \
+	-Dimds=disabled \
+	-Dimportd=disabled \
+	-Dinitrd=false \
+	-Dinstall-tests=false \
+	-Dipe=false \
+	-Dkernel-install=false \
+	-Dkexec-path=/usr/sbin/kexec \
+	-Dkmod-path=/usr/bin/kmod \
+	-Dldconfig=false \
+	-Dlibarchive=disabled \
+	-Dlibcrypt=disabled \
+	-Dlibcryptsetup-plugins=disabled \
+	-Dlibcryptsetup=disabled \
+	-Dlibcurl=disabled \
+	-Dlibfido2=disabled \
+	-Dlibidn2=disabled \
+	-Dlibmount=enabled \
+	-Dloadkeys-path=/usr/bin/loadkeys \
+	-Dlocaled=false \
+	-Dlog-message-verification=disabled \
+	-Dlogind=false \
+	-Dlz4=disabled \
+	-Dmachined=false \
+	-Dman=disabled \
+	-Dmicrohttpd=disabled \
+	-Dmode=release \
+	-Dmount-path=/usr/bin/mount \
+	-Dmountfsd=false \
+	-Dnetworkd=false \
+	-Dnologin-path=/bin/false \
+	-Dnspawn=disabled \
+	-Dnsresourced=false \
+	-Dnss-myhostname=false \
+	-Dnss-mymachines=disabled \
+	-Dnss-resolve=disabled \
+	-Dnss-systemd=false \
+	-Doomd=false \
+	-Dopenssl=disabled \
+	-Dp11kit=disabled \
+	-Dpam=disabled \
+	-Dpasswdqc=disabled \
+	-Dpcre2=disabled \
+	-Dpolkit=disabled \
+	-Dportabled=false \
+	-Dpstore=false \
+	-Dpwquality=disabled \
+	-Dqrencode=disabled \
+	-Dquotacheck=false \
+	-Drandomseed=false \
+	-Dremote=disabled \
+	-Drepart=disabled \
+	-Dresolve=false \
+	-Drfkill=false \
+	-Dseccomp=disabled \
+	-Dselinux=disabled \
+	-Dsetfont-path=/usr/bin/setfont \
+	-Dsmack=false \
+	-Dsplit-bin=true \
+	-Dstandalone-binaries= \
+	-Dstoragetm=false \
+	-Dsulogin-path=/usr/sbin/sulogin \
+	-Dsysext=false \
+	-Dsysinstall=false \
+	-Dsystem-gid-max=999 \
+	-Dsystem-uid-max=999 \
+	-Dsystemd-multicall-binary=false \
+	-Dsysupdate=disabled \
+	-Dsysupdated=disabled \
+	-Dsysusers=false \
+	-Dtests=false \
+	-Dtimedated=false \
+	-Dtimesyncd=false \
+	-Dtmpfiles=false \
+	-Dtpm2=disabled \
+	-Dtpm=false \
+	-Dukify=disabled \
+	-Dumount-path=/usr/bin/umount \
+	-Durlify=false \
+	-Duserdb=false \
+	-Dutmp=false \
+	-Dvar-log-mode=0755 \
+	-Dvconsole=false \
+	-Dvcs-tag=false \
+	-Dvmlinux-h=disabled \
+	-Dvmspawn=disabled \
+	-Dwheel-group=false \
+	-Dxdg-autostart=false \
+	-Dxenctrl=disabled \
+	-Dxkbcommon=disabled \
+	-Dxz=disabled \
+	-Dzlib=disabled \
+	-Dzstd=disabled
+
+ifeq ($(BR2_TOOLCHAIN_USES_MUSL),y)
+SYSTEMD_LIBUDEV_CONF_OPTS += -Dlibc=musl
+SYSTEMD_LIBUDEV_DEPENDENCIES += libucontext
+else
+SYSTEMD_LIBUDEV_CONF_OPTS += -Dlibc=glibc
+endif
+
+ifneq ($(SYSTEMD_FALLBACK_HOSTNAME),)
+SYSTEMD_LIBUDEV_CONF_OPTS += -Dfallback-hostname=$(SYSTEMD_FALLBACK_HOSTNAME)
+endif
+
+ifeq ($(BR2_PACKAGE_ACL),y)
+SYSTEMD_LIBUDEV_DEPENDENCIES += acl
+SYSTEMD_LIBUDEV_CONF_OPTS += -Dacl=enabled
+else
+SYSTEMD_LIBUDEV_CONF_OPTS += -Dacl=disabled
+endif
+
+ifeq ($(BR2_PACKAGE_KMOD),y)
+SYSTEMD_LIBUDEV_DEPENDENCIES += kmod
+SYSTEMD_LIBUDEV_CONF_OPTS += -Dkmod=enabled
+else
+SYSTEMD_LIBUDEV_CONF_OPTS += -Dkmod=disabled
+endif
+
+# Build only libudev, libudev.pc is not part of the pre-defined
+# target.
+SYSTEMD_LIBUDEV_NINJA_OPTS = libudev src/libudev/libudev.pc
+
+define SYSTEMD_LIBUDEV_INSTALL_STAGING_CMDS
+	$(HOST_MAKE_ENV) DESTDIR=$(STAGING_DIR) $(HOST_DIR)/bin/meson install -C $(@D)/buildroot-build --no-rebuild --tags libudev
+	$(INSTALL) -m 0644 -D $(@D)/src/libudev/libudev.h \
+		$(STAGING_DIR)/usr/include/libudev.h
+	$(INSTALL) -m 0644 -D $(@D)/buildroot-build/src/libudev/libudev.pc \
+		$(STAGING_DIR)/usr/lib/pkgconfig/libudev.pc
+endef
+
+$(eval $(meson-package))
diff --git a/package/systemd/systemd.mk b/package/systemd/systemd.mk
index c4c0766a21..f9e8e4960c 100644
--- a/package/systemd/systemd.mk
+++ b/package/systemd/systemd.mk
@@ -12,8 +12,10 @@
 # - If yes, propagate the dependencies to BR2_INIT_SYSTEMD
 # - If the required kernel options have changed, update the Config.in
 #   help text and the list of KCONFIG_ENABLE_OPT.
-# - Check if there are new meson_options. Make sure all options are set
-#   explicitly (usually to default value).
+# - Check if there are new meson_options. Make sure all options are
+#   set explicitly (usually to default value). Same in
+#   package/systemd/systemd-libudev, except options not needed for
+#   libudev should be disabled.
 # - If there are new services:
 #   - create new options for them (if they really are optional);
 #   - create a new _USER if necessary;
@@ -58,11 +60,12 @@ SYSTEMD_DEPENDENCIES = \
 	host-python-jinja2 \
 	kmod \
 	util-linux-libs \
+	systemd-libudev \
 	$(TARGET_NLS_DEPENDENCIES)
 
 SYSTEMD_SELINUX_MODULES = systemd udev xdg
 
-SYSTEMD_PROVIDES = libudev udev
+SYSTEMD_PROVIDES = udev
 
 SYSTEMD_CONF_OPTS = \
 	-Dagetty-path=/usr/bin/agetty \
@@ -1091,3 +1094,5 @@ HOST_SYSTEMD_POST_INSTALL_HOOKS += HOST_SYSTEMD_FIX_RPATH
 
 $(eval $(meson-package))
 $(eval $(host-meson-package))
+
+include package/systemd/systemd-libudev/systemd-libudev.mk
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
