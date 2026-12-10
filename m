Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CA5606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 21:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ig5CEgbQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 03F5B40CFF;
	Thu, 10 Dec 2026 21:43:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SmPZbB2iVbNt; Thu, 10 Dec 2026 21:43:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 15F9F40CC3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796938985;
	b=VHhh6KrASZAEjx+iZgdv77xPIUIx+13YuwAds7iZpDZKGTmryrFPefovp1yfJMuJYEK3
	 35s6J/3m7EsTUVYwMfn4bz1CDUvASmpB9VwbEsDrxz1CaovLI8XkUMq+rZkhTqTUtDtrr
	 9QAM+RFdd7P4RC9GA+k+hR/+iDczJ3mgRTQq9Maegkfk/dlHiHmV+66nHK2dLdrKwZlvh
	 GbrkTS+qC+in6kTXU0GBucfpAEu5UTkhyYRfa3Mqy809ImoKrEvK4bbC5njMA7xyj0y7M
	 P++B1oo50tViAxeuOsPWsGLghldWhSzUYxXJBxu/WRgcNbdZIHDEXirhOFCovu57QEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938985;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=ftXtu1pafgaj57ULn+pQACsOySFlxw30M0IB65WqiLA=;
	b=kagaZhD5fiGp6rsywLgacNU0Q2uVM9F333YwK0c0aTHW4k77AYMNopSUI5RWNaN9u9DN
	 c3h8EgkEvyDNxaj5QKyX5fMhTkRh5R8d7mN/1dLXNrzlxwI4EThwD5P5oXYey3QZHphz6
	 JHnX2foZEPIz0qtBG8an9+qlYepbIyEaV/ibZ/+bKuHp3oCtShhtJhnvoU359TUYnj1P9
	 DG/mh7JVE0f/1uOzeeXswWXmamvmE2eh7mPOuvg9rgYgiilzKhxqYtJyzxXPHWNq1Qg7z
	 rod1ETi3938gEJASDOx+dZ2XXMaaojwr1EfSoxgmNy8Q2umydWQ7mdUqTmcuy4kI8Vg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796938985;
	bh=ftXtu1pafgaj57ULn+pQACsOySFlxw30M0IB65WqiLA=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ig5CEgbQ7dnfUcI2XPhNI+NgiEV8pWGjYWxOf9rXUMYfyuviOWJA/17ZNLjBMFzoN
	 ZZoRlveOVCpwlMnqZlca4F4OWjmMshVB1M/I45pQoe2rOPULuYSYxRHWd5Gg3/2Z6a
	 cKkb1vsX/4ESHQfkwS8O+6w0ulUECYAAHoB1EEKF5SfksdHq8nfTWMEXV67IGpgcmU
	 Qgwc2/LtTCE1BarCzaLcz/tA9PoM9tD9m9YrVEj7OwRylp55kcz9/TxjkZqhIO0mMu
	 P0tSJPHNkBeRzoPXJ3rAdb/e7Q55c7cCGEphLLiLhtAUXSzJVGR9gYdw/+f9yAue6H
	 7S4z23XawtBug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 15F9F40CC3;
	Thu, 10 Dec 2026 21:43:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CFDF2FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5E34181121
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GOFJNWHVZUBT for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 21:43:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 17CFD810C7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 17CFD810C7
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:01 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796938979; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:a4jFmBFe+x42eIZ+urbPWSv+sWvw
 o7gVI+jlxrm/i44q9u0V8Lvxz1p/+BpynANu0cx6bEgTfIsuyWmxVpoTs7uS1Q1cxiu2ZUDO57K
 +jXdRkjuJrJmDmeYtKcusdUXqb9kTJEiLQxH2u7/bAgX3DAv0/NahaAD6meSnCs1Z3+z8sOKWhS
 WLP/IRkJt3satvRyqbOZElL+yBx5Mt6YmZSqIPl//b2wY+BSKYggxsFe1cFVnGIXu02xli4bPQJ
 otoD/m0SnsQD4oqks8ivKYTCF9+l75/9BS183zl3e/vF44XJm83ZiP3cIhnU132BePBggRN9g9W
 AbLrZ07WpEE+Lw==;
Message-Instance: m=1; h=sha256: 9IiwGBkTW+17tEKW2mehClzemyxgW9D/hseFlyz3Ks4=:
 LINl+wJxdPZPjSli/kApsHrvP3WAlIhz6QokU6SkZy4=, sha512:
 G5xGVb6bkqvGPQpcvqj6CFwiMP1GK+lAWuumzbJKSvPPQ3Nn6o6tpN1nUiZ+5X3M2Or8apf5hldN20SqSB91Dg==:
 WuC1JYb3Q62kEd7BiHvZNrOOObj5g39YPw5ujbxteOmHRoSqLxa+ml6oB5CKzfqI8MWU/s9SV2uJLhYdrobKCw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M72oH-1xVQ8D2ZZf-00Dmtk; Thu, 10
 Dec 2026 22:42:58 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Marek Belisko <marek.belisko@open-nandra.com>,
 Simon Dawson <spdawson@gmail.com>,
 "Yann E . MORIN" <yann.morin@orange.com>,
 Peter Seiderer <ps.report@gmx.net>
Date: Thu, 10 Dec 2026 22:42:46 +0100
Message-ID: <20261210214249.2200055-4-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210214249.2200055-1-ps.report@gmx.net>
References: <20261210214249.2200055-1-ps.report@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:kgcWYfYYpR55zkMjFwv08c/3jd+QGBsj5Ls9TNs/6a2sPweRC/Z
 HKM8vR7xdVuQmAamfOnXw7OI7T9IAdyAcIrZQ3gUC+1gjEQSJgMmsvlXatCuI+sFzcDSRoe
 7aYd9CySrnUW5WCDc9gQ01EBkRzhsHRDl1rOoO9rqRyyTwPTH471ssJI2KsNa5rloj5PfYj
 +FEGYxoRMUZrqwH7BLkEg==
UI-OutboundReport: notjunk:1;M01:P0:QXI+RsXZeJw=;/s9tl+Kf+plAC3CyrdVJOarOS8q
 IDEZeZDnnQ84kTyURbdv/Txc+vSQ8d1FwPHnRwOgZBzozFvPf7pQFJzrTWq5mqYk8MNNMsv9e
 MAuu2iN5f2nTIpdTUjgkZ6toIoDoKZZ0UbqC5fxZvtLcONtyu6/xQSH0jv2HD9KpjTCdvFN/F
 TtHgPKxyFrVGc5gjRYrgWlSOkSARYym8T5jL1Y41reLkED/5bCecv2XVGO1nytcTjyleO3cYd
 RupVMaR9nAZEAe06TWaWmYD7RELC1ZXoi7dXBVSTRpuVYy+mranqLbwB3U5+tm3ZWCQ5TOwns
 XfgAOwWuG5OPztvx+HKmxTBEKBylhP/ZouqKRsxI7ypSRRTgGcxlzeAP//LDGwYlwQBeUvlFB
 fVdFRCgcQgwvY14lwlr7pq8LIEBALgDFHboItZKjTRFZoTm8cxkO/KIbQB8/aZWfcx2RhKR01
 WKqldc+5V4F4a4A6Wz1mpDcnbaNK/Xx8ktmdR1AaCQHgBWSSaGeu0EWBvH7C9RpLn2BUo6tTo
 ACB8zLS+5+F3Ww8V9J+dJti9d+UXpaN/ZBveE01bnO2hzMVzSTiXOY04uyqKrbZMQpQawbTN5
 3jsTtiw/pV7pIL3ul5RvwqWk8Ox2Fc9HDUbjGBRMYivzuIAtdC+ByBcR9Hg3TmmYZ+zBkbHz5
 DoYttPGS3jTBs7hZKx3It3Y09vm77tjA8L0d96wvy7/5CdO6JQWVAxjDvBe1wduPNpZfG31A2
 82VXAwrHA4/UZO5FOTAqPzRZe4IIHaC+7vo01g2mXdqw3R+wLU/CxR16JSQ67YQN8aNa2In4K
 mUrbHvuFtXIww7j0yNmcEOKdhDyyU0UDeOyS+9X6jOZRLBzPYnHEcnc0oTZvjBjMpWCYsFsje
 MMrlOpafUnpcRmctoFXYcF4nTXc3yw5ys3MMBRuE5GOTJMfERr3BRCs6c9vjCdS9SX0X6BiU4
 bzVWVqt44Caglr2XnILbX0JXBVxkGdJv3IeW51u4WOA15ijoWlPcM9UqcttH0Zbwnce6mYQJn
 Jl/cYnWSpKV0KU1AZptTX6kPw528B41BFX2GHs1kHcOm3xS59PrQR9vBYzT2w+vrNqkqGfPv2
 HGl6USz35W+W4pgGtZSkq68bDUMg+RhzH02pGVREAicDnS2FOFYM70zzP7ccODKjGZyx+qkJ6
 jjA38Luj53ukHJSKVoIhN/t8vmD+b7A9Si3RTJ+8tgjIWkU9epJ73p38CaCokYQVinwkCBTlx
 bk3czvNy1uNxJG9evTon2nP5tVd8ZoEAR0jcJLzm4WWgCTpgVNYqUagkDFLnkqvpXS9S5jqHe
 EAkghqYNUq2KOqbh1XZG+FclExlt6bSpJrGwvYnreobtL7nRURmemJUtOH+ASumX1oUCHe1mD
 L9ax5CeytECiFJKuNtDw9lYgisi9+jLxcD3I+yJi8M3ZLfO+y8CXf5Zk1fBNLAY/zPzqDEkK3
 qPuWoBe0FW5jRHsI0Q2g4/VECxgZduC/Hb6kQTk4i2QxY1eXtSZpjlVm0IvQnY9L8dJFARa2L
 LMyaJVstfTVRRkR8JQ8Bp3eqAQOWW92YcN45mzVh9rlNDVJ97YdTlNp48jgrCE48CwXuE2riW
 nxR0gSkEMPNrdGA6hBc6R9DC4q1mLRb+zKHlKio++/eRrwdPr/g3pD/OL2WbtwaBV01ZMkRly
 +ivAggYGSzwexJfV7c0ER0Y6Ct6OJRzQ2VK0ipTKna/2QyKEn1E6uptfrf8jD6gT/rzyL0Dn5
 g/WvYpaTr2hpiMXjnzPS/WdE/R2B29njrtPO/GdR5pqdTNxamSgMXKrDqeSX4sBUdHlVSOu2i
 dojipSPna8Imya5jOza3gxCUF0+7VKfSaXNRje4Lk6HM8hZh0ppTwIVCiHnFpwusJycTITkrd
 glh9cbNAIuOIUl+v6bmiM8KoGHnT+323qXRLdzL0wUBtG5EnW0Q0kBC3le1T/rm/hyGd3pNkV
 IlhlUlnMRdW1vthuRKN48/bi0QASYGBd0tPG0c4wX1s5HMmHV2XEW08FlnNakB6F5toF9bP7Y
 ooRfdPPkjM1sBJ12r2bzoC68ybqfdps/X5R+wFS3hdWJEumc52wLvbnktfe+gx2F1ytBxJH9B
 Kwj91BaxdIV/0m59nlmQAm1y5jueaybxHh4O+YJ0lTEZLf3XJdgwKedOrhwftJbyyksSmtyTd
 KXjEc4vCGdtG9R4lqyeGgwsI7i+qGN2M6RiNMJJ7fzpGWdpCHIOSdjadoNHPXK9yd0HYAEWXo
 b9JbyTVVhXZRwZnqSG8ofFx8zl+I/kmmqQIMnln3MIrz1yuNL0VvqjKoB2D3gv1K6Lbe1OcbB
 pi9/Ysekker1g+4Vi9BYTB//NKAYGW7sKaTXOA0AuhPJlFWuyFKA5Ml2oTOSPmoFB3x7BdNH9
 +xp3hlOum3RmJQY0RqPbW1ohwEJniF96qQan8afS4UJAdCjGxe3OPHw3UkdK3Cso1s+EZ8Eep
 SUeqH/NWSSVjueV8EFws7wok48YMQGaTpZoBD47XVZCn9iUMDgNpbapvAtTj0KlAyIGIjH+it
 H9Qt8W7xr46qTl4qsuqL43dHmWgC5c7gTIx77uGYwuvnZGLK1+DswILBdV0Hm2AMfms8dF6ow
 GlkTw5NRM5+nDBB4+m2VfsXaydyBO0JDwXYFFr0rPjgNt5XW5l0PzeO6DnQ4DNbGhs+hKGQ/E
 gH0odHGpTr4mMQSlJR80BBjRHFohVkeg+qTZBE1TqfyDtcLjf/cDLqPOFBpit7QcvqJE1RSET
 SlQC+UsBM+2uIi+vshDQJuHh87HGMJJMQH0/uaMofe7yzY3W0jvm6HFsQZDTxGOPAE1P7ucwo
 d0sK0A2W5F1B5dwz41u6js30Kr1+biXWnKPgjaGDmDl2fxle44gXwbIQ7AhB9SxeEJSaWz0LI
 zuzBwy0c0WwE9GvG8O9Dl1RcsfwDxi0OF5y8KqpDJYdEcPEWRYxK9A9TeHA3e9pe5w4LJOkmN
 WvwZ2PDFz1uOW37C/o4uz0v6DVpyzLUPtfpQF/YbjSg6zxfTmnmZacei1B86MHILT1Np4lS4Y
 JDV5i1gHlfWE7U+AmDWiVXsEFYrKXV5uMvlHxI9sgXAzHzLk5n8ujSCR1SA+4zcnge3U27+4O
 YimYTIazAiCtJb+C5TAukcrozvr0WzfDrbhzxO6WbaM32H87kNNmhWJGUX256lTD/u6ye89UY
 vCISr2Q5n44R1Co1E0cs+mTW2nJ22hb2hiiV/S6b4vHgsQjlj3MPqOaG53+dM4IPbk4uBcFkG
 gidGFeKJgJ0Vi6zuJ0goffkp+7VpDr65QqaNRQfgaT2i3nq0IPe4MkvEnCzTlyFjlWWqogRfb
 dpBBaJXneBFIOVmNL9ka30sRcacHzaRy6noQOH+UgC1WMM57pmRbKqxyviR5XnFR/iZK8xjOL
 bVTNVdBIJpR9eCYzamMhAyBnBWpjs9upPAo+fS2r+vu1eoj7+d8gMHeivhR+V6GrdMODqip/Z
 ejkkhQW+t/D7nsyi9CMUgRGBog9vUyvj4kgjg0wAndUfwjDZZK9m5TGo/Kun95gUIDhfY3PnS
 o0mhkYRobu8awpFOCxwznlsgCBdehcsMWgSaNdkj7ZCs0OC5KP4Vm+0HioV/tmJUK2ys6di3k
 l2AZPhEpPpflL4mihQUV0pVfZU3RcfWdf3UFoIm/rAcNSRtTiZZc8v1auxD+hEVNvxjbmB/L0
 zEnWeag6a8Wn7knSP+bE0YkgD4Fpzew96ISA2t7YOvNLwOlcoM6dC5FYgGLvpBT52j4o5eenW
 NhHqHnYvyoPgMozQK5UY1AaitK0c4SutaMZsgmTDRtY2MjyMdfca7t561rnyuV07o0x6gyWYr
 scWHAhoKof+0tXglm51IkhOm9KrZwdQ2//5rk0MIOGHuJuP4XciWC5z8Ksf5YZdXBrXn1dO66
 CJ+ILeOHE5OoXvus+ulwfpMk62qopXtgZ5DtpvSXaa3uAjATwPJ1DF3h9jPzGDYMj+9NVA4vl
 BGEg63c3HCq1z04KuO19w5zZLs/2S7bsZKl42Fl+Vy57kDZBdt5qHuSMISyKtnhdKzmjKmtPH
 p4P+vn7iA+SK05ipvCo5MdaQTi/mn+Xn+jmaYP41kQdM19AToKkIaZEmG7jiABQ2mUyc7xXcQ
 r1yO+OEafqVyqB3YS+bUSaq3yF5RDdsbH5wBX8o3Q8s4GybMn6vyauu7UPs4ZjlXt3fnSArZK
 soNgBEPfOh2xEgkG4bpCejWk/aOh/xMfgL0vr7Ab1E73yFownpZs+rjamHgGL58iVNlnClhX4
 QyGCw3aV580ZjMTg9eLG5ms8GJEOO8bSIjTOmC5Zzso3z9koSgESQECMEYx1+25UoCRM7vnTE
 zVEUtV9VLJ0jhTkSsQtyT8LcykAxIL8/mCsoFTWevr9qvM5xSzlEjFOUGXBfVZ35Fc88yEEDM
 D7ykW7iOd4HZYhL281tMqdUedpldnZiPckoA+eXH+/bbxdqeT5826q816O7xwNuyZeMQDV2DX
 gnAdHjbu9RNL02IQMZNv2ax7UcdpCnMi64s3NXpqJzZEeMqXrCQqpRdsDVRghtqAWrRe+4Awy
 FK4kQ8K7tjqPGfMCLIGRb6+5xmbkp5PTR6mDP7ezhuRSqCBeofgRU1S1dgUSWcG3wQ23oSSTy
 bZVCrzDUoXOSYe4KcBYZv5o5TxQRW10zUjeWSW9ZOONxQvooEvox6qbP29xog51eSaom1tXjA
 hczonQ1di8IbcMFJJeJmgOtf3b1JMn6XyVRFd1UCnQQ3SGy0ay3vFpWnXMpvHiicqSLj8NAK6
 tErdassSOvMaEmymJIPy/Hhc/N9AI+G/YyhGafeCFo2a3EDZmgpRl8iqlOan1gZhVecl9cqdF
 BrSE9Kh5N3QJYHoPOM4h8VXw/XklwtkKWDUnCyYosshXSty1lQi5F8fslgGrTMm0eLWI9LDVR
 4LCFFvrE0hxfw1XfdgZnRIpAwlIcepQX6S4tb1SghLdqs4Yk/a7LJTIVcmMUw6xbmfacNBSF/
 XFeAsOGbezwJPHXhDmHs0UlYwAfpFnMfsNyVojqccN5LGHWOE5TKk5AWHqBU2/c4q46xdMN78
 Hhfo/qFY2DUQOO65A0/1ue047vwMubQ7S+axZMpc5HCR9mzUw9rlyS6R3si3HZF/oFRceporU
 XcPhnvtYFwby3AsWn477d1NJqaXZ68Vp5rSkdLIjRYDBdVQ+gZ+2EgYe/bssSrBHYxBBcRvjv
 oejXpibd9w85JIOPWtE2bXGjD6qC1bQaMpQW0AOExji/FmNOD/D2oo9WWqj4GyPpjQ1DxRw54
 VDRmycJFBACVRa0V78hU+lK/OgtwSeVKOn6F/4O4USEVev409ldP3JeSNqUuofxYklah/BNGi
 JpNA9WXgbLTjBNciPMVd4Ncb4C+KAml6Komkuyx22F9/7qApG24FyMvEmvNGx1D+2b3KupFol
 DAkldPq0GAlcCSFGR3gdgKEIuNPbOfV9/a0H1IfdbwmQugNtH5U4Nk0q0BtGWjKBLmmrM51K7
 /Zix2KhnxEeJAtOuC8RKjdApNJmByeXD2VTjwusHvBbcXl4Is80D9cBU3mGgM98LPbOqEOtzG
 mChqyNfd88wMwDtWCFPvYUj8kYWNMUuzclgMdFspZNnN95DouUrRTenwYkqwnGbLOFlS356Hg
 fbvmK5OzS+/7Fo5TCNvRVoPdvy7LwtYi1RMD3+pXpPgMRpENy7qYR+U70vNhbOrLkw92nlOes
 CKr96yxv38eX/YE2lYzpINuYwkfD9WMicQwqHRgqdL1gg11XSOMkQuv6zcmkgPZdACuycnhPI
 7upZG4wdHUDc9o8TqLGayw5UZ35ovbo3SyIOhOCXc3BkIExR48DT9IzNGj5l690wiQHfBYsle
 PXfmhsQtTnTAbAIhOQBO1PX6bydDL9dGHTSeZMOgZb/B/NYfnG+T5+95crja6M131M7FFUga/
 rcu/ZvWmVnzO4m6C4vAGT3hjukn9C5Ws3riuNRO/3hGS9ejd/uMq0a71wP+/2APN2XUp0NXZb
 VhnJFayX8V+4R7Sm2/a8S7k8PeWmvpfw0c0WfYcbV2Acp9jfxDceZdA1tnGIm7bxvq+1gPvTM
 5zWbvIM0waYJr1pXa47LDu7BWhq4aEAo6jgzer0Iud91fSnVzpBrc0MYmHKUhd9raDT25dHaC
 eDG2OZ1PLzhDjZI2S8DJOi+Hw6nkgmqvl73xmcmW9tG96sEjLpxbOB9xzDrJ+utdLKDU2hoEi
 heakdoS/xeOG2oDjFoV7xSQWDEyFpYrZTq/9zv8eZmavHVm2DExnP3766/DgBSuBgJnkLhOc1
 uEa9fxXtIxe92vKoluPLUfFdrrIrMZ9sezqb8cu1kfnDHSSmKiDLLrPpJFYxa/PBc93ej9NLj
 QUpcbOSXbiXNKP1ltidqhwMljUhkMIngZcYpXA1pBbxb6PeGhX7Djq5LnEdEjW64eiY+yi1is
 5etDuYMTtKgMDoA9Y6OnbX5vBkBbNUEzmXkpV3QFSTjYfLnIeZ2jJgLW+i+3WezbKg8IPNZf4
 fjq3oCDBoYkCDOhlzVsuNeNEUzqsM3XsyuCTX7G9Kj+v9Hy51aMsE1Qv73HsHmmIJKEFsUl0L
 gBPh9UlvAUXLu09Fs7ffDk3nQ4I1ORBt285k+vnpTWE9UT1xaZ8RpShCOePtIGPbcRZvpNJ5F
 lUcfpM69H6VYH4uWyVxD4MN7vUyaOMRtbE3PANIvizSrqVazC2axkJUxADlYinBefBEokJl+Q
 9mPVNlc7+0sC2lvIwac3rop+9Yp+BHB+3rCQel9OZlWHgwms7jnVaxNm7OEnDxI507ZzAA452
 FmEYjjUDahxk80WhHSgnDj1v6VBa04jgJ+UaVc5RYqur4+Hzify+KVIkDsvdjs3sZi02rNobO
 PH3j4clwgtmzxea6GU2MdsQyM8Q/NeNH2MhzexD9ni2XD5RV3ncMHhlamsA42pxAha0l9xOHM
 cEuoFfk70pHmfhnF+5UG8woU6a1cHIusmFu3+mggkW62HtadlGGMssdF67ujAs7dEBPVhsG6Y
 PE2k8ZMugNnkHYf6ClrgrpdqGuMPjot/bw0bxEK19R+iK8mAeVTeoeZxwB+2L78vf0wmhks9t
 s2ePyUsgdocWWHlzpIQ2g6WUu7V0NSvIb1GAbsLg6h7z0etCLrIzU70jn3pG9XBjxcUXIyI9z
 zp+yV50Tp7o/rnpmWgZUFOzfFXH0EL6JPFHWHRKCVmaE+7mZbkzf3Ay8MDY6flX/e+JBDJKFP
 snBbiRMRE2gSewk13aGOSQPi19b5RXR2kzf30be3hfPL8lfQ99QnuNLPsOT9ROZtOfv6HaoDo
 ftNXS53mfbAf11r98qNfUru6
Subject: [Buildroot] [PATCH v1 4/7] package/neardal: drop dbus-glibc
 dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- drop dbus-glibc dependency (dropped upstream since commit [1] - predating
  first version used by buildroot)

- select/depend on libglib2 directly instead

[1] https://github.com/connectivity/neardal/commit/c0d7c3d224309ae191191e9d1125a72b82cc29c8

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/neardal/Config.in  | 6 +++---
 package/neardal/neardal.mk | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/neardal/Config.in b/package/neardal/Config.in
index 5f33ae4953..9219048fed 100644
--- a/package/neardal/Config.in
+++ b/package/neardal/Config.in
@@ -1,11 +1,11 @@
 config BR2_PACKAGE_NEARDAL
 	bool "neardal"
-	depends on BR2_USE_WCHAR # glib2
-	depends on BR2_TOOLCHAIN_HAS_THREADS # dbus, glib2
+	depends on BR2_USE_WCHAR # libglib2
+	depends on BR2_TOOLCHAIN_HAS_THREADS # dbus, libglib2
 	depends on BR2_USE_MMU # dbus
 	select BR2_PACKAGE_DBUS
-	select BR2_PACKAGE_DBUS_GLIB
 	select BR2_PACKAGE_LIBEDIT
+	select BR2_PACKAGE_LIBGLIB2
 	help
 	  Provides a simple C API to exchange data with the neard NFC
 	  manager daemon.
diff --git a/package/neardal/neardal.mk b/package/neardal/neardal.mk
index 28e2850e30..ed55db7b48 100644
--- a/package/neardal/neardal.mk
+++ b/package/neardal/neardal.mk
@@ -10,7 +10,7 @@ NEARDAL_INSTALL_STAGING = YES
 NEARDAL_LICENSE = LGPL-2.0
 NEARDAL_LICENSE_FILES = COPYING
 
-NEARDAL_DEPENDENCIES = host-pkgconf dbus dbus-glib libedit
+NEARDAL_DEPENDENCIES = host-pkgconf dbus libedit libglib2
 NEARDAL_AUTORECONF = YES
 
 define NEARDAL_INSTALL_NCL
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
