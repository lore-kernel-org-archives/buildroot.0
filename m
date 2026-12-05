Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CB7606A330
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 23:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SWeJu0Fn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95233605EE;
	Sat,  5 Dec 2026 23:39:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6l-j8zIULWzY; Sat,  5 Dec 2026 23:39:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7A511605F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796513957;
	b=UFblHqAJMwHcTxhiDx1OmU9nY7CyngVgAnyaQXYQY8xJNZXX5Fgjdx+qsjpdHg6ZFsrf
	 fReC44NR8/T/BAs7Ub7YT5GUr+O2dkmfyhEOt43UXhNKVd4IciRVBCumTLaS+YFbrylJT
	 SzpcS8WI6Ye7OOpWf+W/LUNXCukM6rsRO4ATy495qN/io9OYlklF40jlYqqW4WTW+H/JI
	 +zq5PJ9sjFMwysRwTuLOkCyY6rfWiyPdcLYzpg3JCPq95zD8s5anO9gDUSmQuxnM/RZj4
	 6FHt0V1zLkSrs5upIhG/bdS7cYTWuXaxMNzrNgUOwFCeU3POSeZkHF94VMMH8Qm+Q0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796513957;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=bjYRKeDm3INofLzeuhEW1FJUPeHOPf3m31DfNt+TbG8=;
	b=O0DkBtdhmxlM0W8oXsjY+8Le2GHvzJSkRW4yuvWpk9SPZHzJuy/14IM8tTOOC+73Q0U7
	 En1C3rLnV6d898Qi5A02MOvqPqrAv0Fzn8nBPeoVBtn+2TRAYS6nau3NGl8/U0DbHB/l/
	 1ZPfFUzL8suvXv6tDgeXF9ZH8wXBGNgsmFdYjGm5ylrZ3Ho018V3wkHxp8KRIz+qr2Wxh
	 3i6+QvY6NWXNBUl3SE9a3Aco7577MrHAHaplMtWVo2TND65fu3xF8Rmg7F6hY2kc+nKYI
	 pNdNke99Nu7WSbwoguJKGyly1m0XPDTukE13qmMj6sZqTXCdoAbbN5aqAGstVncttLA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796513957;
	bh=bjYRKeDm3INofLzeuhEW1FJUPeHOPf3m31DfNt+TbG8=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=SWeJu0FnwqD8zPCZ+wQjOyWceNOY2x8/rqOn0fZ17EsUeZQg504+Snxsw6kzqoCLM
	 skmmOCUAzP0KAyUI2CHIe9SEnTuWKma8qL33p29IOiSIIYwZ0ujyZesA1xkflGqr0P
	 8m8CmF2NpmIe/yeVNjOLWMMEp8XkrkdeNdGqHqvop9gAM/KHr36KX2WLs1IFlofsMz
	 KcTw+x76FD3W1uCK1gOFjZmr1bYkEBNNltkOn9bEqry9GNJOsFkxqoz9Wj8Ndp0gsf
	 BCn0nP0yfjoWy0ZSLbiZ1Grd6gBXPL88jQ56oFj4P2zJPEzzv7TrRUddijc9MqaqWj
	 mTId6HFFIGTVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A511605F0;
	Sat,  5 Dec 2026 23:39:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CA7F72C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 23:39:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BC4AE40511
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 23:39:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z9iMzGrgIbFM for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 23:39:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 300AB404EC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 300AB404EC
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 23:39:11 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796513948; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:ZJpCs7VDxPVe6n7BjIAwANXtmV3F
 HShWwN9YTGkz/ltxvkfWgSpJ2vEVMcNBYSA3xthmWyLEii11sy7EF/dPtKYmXmvoscr3wEFc3kp
 iqVVWowLhC6xZcVKDxOTe5eJbwueuGv53fzI6V+CmozstbyKb9ulfo8L40YbSaDf+TUGjLHSOhH
 UQhb5I0eoSFxY9kJCMgDF8O3QII/7yCgnJ/ijaBU0AL1bfhSxjH+klqMreo3qyj9ok6UuD5FQ/C
 XsuT/OoT9uPdKbDExjcV4dMhEkuYUFYpdngLlx614EO5sBN5Gqg+iphAwzYr1rTgJN5Ukx9BZ3d
 otxvNSSxja/ZzA==;
Message-Instance: m=1; h=sha256: VaXx8lgwElbqg34X4TPgorRMXO0uH7FdMquUQTKgcS4=:
 oFdZxT4P2S2HHNk2Voz5nzsk15TSrfBCV1xuk5xWbi0=, sha512:
 n2nuAgIMhB9L5UkQZfPidyomLkfGgHBWV08jd51C5zrXPUrohsY7ghgvHqHLRSWkLqAOiRA2gR+U86+JZtYwXA==:
 8CkeHuNKg+uIzZk4tQTlHJY3uq1/ucDqaqZuiFwlPAtCGMPxFTGuPeqPTWGBtditDC0ujhAP2P84PkKS3VhC4w==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N8GQs-1yV6B12g1Q-00yzM1; Sun, 06
 Dec 2026 00:39:07 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Fiona Klute <fiona.klute@gmx.de>
Date: Sun,  6 Dec 2026 00:38:56 +0100
Message-ID: <20261205233856.2322231-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:GNePdLbsVCJB0g7berKB5QBvEoldODgR1tHypXLTZECt7VAU1X6
 wcnmlWmBt8wFliOZTOnDvbj8XXvtCWkNhgS+TUNvHfJNKcNUX3Kn/lIE8MZHlo8sJAMk392
 kLpmPITSjU9PNfzqCZe4wmAR2+lUtvkvF4gC0xYza3YyskYgeHwEEP5bsZP1aqdbPRlckPw
 GrBciTv7tVAk2IpSx+TLA==
UI-OutboundReport: notjunk:1;M01:P0:72Ohc8+x/uU=;a5Qky0vSzSxu376yb7nS/mAM1+m
 tpKaDDfJNxmU1xENLQvDt8VmO0PEt9FOVgSn9YVxH/FFHQH+x4AJQAVj70P3TFcwi0tixDUSn
 9lLa3u+MXlk4EdVBVaqas3UQ2c7JhNdC06p2bdmvA/TsLvA/EdGBhIDXkUZrP9Qg/Umb3sDAU
 NYJHJ7vFIJLnTuKYFwlpEDAzka2DCjJdw+IyXywpe7qSXJ1D0QKK9qkgjRgqgi5ZiUbHmACR1
 YXlFa/3p0OrEwtB430v2w1+9myAt48rMSi5cVBCgFv3gPW0Ez0qieXqsysaJh3P17q/tzks1V
 c6JcHL4Wx5g4UoFiudivz5WiE4Q69hR/2ZvJpDxRZrdsVhOnomrwxdQViI5n9IxipL1iFriHA
 HbkkD0lTL8zJNe5OY8vWDb0G6C1+PFc5n9hx5ueBOEXOwbwTKe49ebHoH2mKLjK5UYnO7Er2r
 jk0W7Q2dMqfgZv420ujN1H5Miwq9WA92r4E7+Nf1Twh9T8IOXC53xlyrplA4Rk3ofJlDVhYDN
 VK/gqXf0jovmmuUgCleiwZVsZaG0DPDCrvArRTnzl/gM+UeZIeBJpvjDHCVc8z1bqc+HJ8NTs
 +Bhl+rzadJB4FOgsZVj/d7Ruh9YX0vCO0xDvVQbCL+JJAFFXWs7UEC2konfiZ7ztU4TRKzwey
 aXMQL8ovJiBaUjtNywzj1d1B3TXRDlz5RGbcVRvUSKi+3kJDG0+lDEJnFLxdkE3d2rKef9W3l
 NKlnc1ZX3JMgugFOCGA1ubJ3sJOI/1XNMTsICtCa+2qTfZVD8flNZzVrIx/A3g2Kc7VP1Nk4v
 FSpZsDRICiBNlNV5iFnJsI/xKq8sOdEhMK09sKjGPOfzKIKJ/WImeEb3IsrKOaZaXHde4Pq3/
 7P9vEO9ma2skDwJ2fjwf/9Vi2oP8cwaDYKMds/Gf696XeR4f9Cjg488tXtUYwtfzPM4RwpSRu
 pyi/NkHxo8OANSeMGxNO/S/C+dUUWhB8bQtZ87iA8hLaPr3Kz7NWEy14kgwNwriALLol/1aCi
 Pj/gqKlLXVw5CZbEzxXXaxvE7ji2JRXx13EnD0dU3h7D+YLUnEeyoVN6xbL/4BxO40t6yhFz1
 6P+j4kIL3hAQ544xKPzKeW09N1BCSjAk61rnE/GjK1qunP6kK0LXQK0fbNhuOnYZBkIg59A6+
 YTRF+VA6qF1LRCkZG4FFKOk/D9kaIlIsCvg0clgSFAdznpIetVPXyhg0NBjONUHj5A+DseiJW
 wEHGLiSzBeLuHJcGxxIP1ZZr3cA+53o5eWk0HdHQGc4tacGkMSsYc5mF25dmGJ7lkiYjxBjAN
 AJQw1isefti0nlsRgoa1OcRLaUXdP8uY1XXVUGbYkqogOG9C28okx8OzUsFn+OJSlwklC6RRI
 AUizNMqRcYZS/pMR0zrN5WGZs05HII3kTN4fwvsZOtBuoB+ipPxB9zZrvc1Rgho4HoI3CSFhL
 1JYtzRGcjBaqBz78Gn0bLh7IwwSjqwqr3qUA0PcM3qY5dXrdfXjTLFlwvcvRrub+TeaReEda5
 kIuaNF8zPZA/rGjAz4hkzjzx9V9HOlAFzxb333FNmqFJmefttdcTiDCLDFYFm8Sz+R/qdib9E
 6sDlQMK99NpAVW6WvwaAaUy/JgA+1bZqP1X/peeEHkLbGCm/hvqqiSBD8mmCh9XFR1H7V/loX
 asv70q3vsj8f9/tI/4a84tpVG4DckA5PJXQ5LDQdSGDv2tBx1bxfAMyzlB2YHNoqX/tCxEJc8
 LBVZ4cyeN9Uyfnw8JyOB3y/ksSsoDLVEbES7Wyvoo3qjHH80B2EWM7Yy4Ditf4hN8WwivsZSL
 Ixd2sVkdydQojrbPSB1ds5PhufH8T4qLxv7fr2UFXBQ9JCDtlHBcse+gC1xWKVKwz2XFVeAXU
 tSFExFXjJsPZnMjpoq9PBuXhST2S8Cg+afhcHQ9YibIHRKGimTmq2XWgevBGFdlqvamTbOfmV
 ukhSApFd+FHcJ7DvpZ5BHQevFbsFSu4/JbyAK6gjBpe+MY6lmwezO+egikz7NBly8QaZfFsWa
 742iBsOD6h45cqeE7jsq6xarBTC0ez6JC9BnFDOgwx7wFkq3yJyxtaUozRzEP6+d4joi536va
 nnacMx6qpHDnjcC87dnSiNOfZiUHsdJW7oLoDt4PNyIkbMgiuH3cFGpZi0qhFxXDPht6BVakw
 VGmIUtkHJpT0WVR1eOQJvNq4nL3RxKO251I4nAZ5pC8Y3y+R8CAQOoEJm96Z2fXvzQ7Eq/RdJ
 FMYG3EU8Dc3NgzgayOjN+Pl7PKWYlrKfTqwOsS/jRkJhkKJYQsZjJ2my+BeZ5TQE7bsE9Mq8s
 pkw4qiKhUvIdtRbeunsOyym1CQuWl1CkmN/JasdIl9hAyiRt/IuFMK67WfhpG8gifSUnVEmZg
 CIKYcvB8o7/XVYLQnlxe34/lHzNMsqH3I7wEkm0uYiwqpG9szk4Gteu9IDKj0Uj+J+owaZwdE
 askRXXQ8r58hspIdYhyxxgxq/NUWWuZt9hgDgMcC93wXVDP08IGMgMflaB84Yr4LObkQCvst1
 AAJCOeQAp5WT8QG5Xy0XwH8u73FjlHBLk0pq2skkzsv3qnz1/OLGVyOyPPMKwwMUIfSYdgOQd
 gyImToPm06/abi2cs0abG9GAZkRIrVu272T/LesvBTPrHHqPo4fh13ApBCdt6Ky3s7e32m0A7
 FxzcY97RFepGxoHr4rSaYFbq1S9qtnyAXi2NPwPlch1n50iXGu5FPQO2uYXWBmALMALFtDhvx
 guRkeBRL+rFJzLcY1HABQt8wR0ThGsolJ149lwYTA/6sqkeqB56e+nb8Ipfy22u4HwXHEdDNw
 pRpT1ZNfkxwj2L42NTPvszUNoHzx+NmFZlrHkZDpd6smHKwbi/TUO4EmoTaq7L2WaOygseZh7
 g+IhwXUSElhvMBKCVqv6So4c3T818AweeXB7ECLHXbGaxaaLRse5e/PLc677lJTJg+NgDdi3Z
 DP9JySuGL9W3w55wzJf9HEFrBMV0vh92hrGRr6yhcu/kIcZ959icW87IbTorAnGe2SDlLhaTZ
 MmGkCBRHixE/LUN98Kj9D+9LYncui/L/GWzJHsdlIYdma4OGfziDjbTAQXvjgqlNSS0PGwk2e
 H8RO+qFbzbDNlLEnmBudJfM6rf6H2HkA+B6COKCgczdUsKiiqhKct/zlVqeEqWlr8cRV5X9OT
 gkOdWtcN+9RXcz/h3OtzMqvFeZxtZPqiQGH0qNflqGRJ0zsys56+Df8JZuwyzCfAV+3jpsBj6
 vA1xvcbJXii/cr8uI+RUfPmg58117/72porKiDqISMbi7Ns/gPAi2nrkLoGChHzctTTaDH4Vd
 udHyQE7n8v194hOCByg8ZD9D/GnTqqmQu8wrJi++xKAJz7s882FNacJg0JTuYo63ox+4+dcYC
 wKxw4/6fWnMZMtgNtq5d7a/1X51/7EH/h/KH3f2F0OG/8oBGk3GrugSEZmTWUXZmfamkc4jz4
 Lb6dwdcZJ2thaNpgU/9jB8AdBh9a3WxA9/Myb1lNkmmvL3SOgNWnRN/wJ0DprsidfQ41FRgEH
 HFBCyWB29XI9W8uwuYE6c6zwOKfy1WeSvJCKEiwxSVJqfraBInekDfFEhW9zS6vNUWT4Mii0O
 27Ym+TYNHI6naOsdBKyE5A2BM8slqtzsaENFQei/mn+g6XED7AZEXLBwxlJ0TvChEn0hxtBZZ
 IJjIR9gqhu34v06+rxIMQ+IyOURfQSJCrY5jG1VltTKUFZZVKC0q5I8eRIMLpPG40Gg6h+zcY
 uCkpp5jod2PPH38chxnz893iX6dcBJosrY/XMvuu+EMraEU7qGDB8Qw6DZ3oeuMhnGgsW0coS
 4lsDg6gFT+QmxtnIlL8Pet6H7a1cWgZc8utxZSTAj+sS6a6KK6qYk3gh7GtsT96ec5ORdIg3T
 J6Fj2kZblWH+pS07tJBU8nCmiEbuWiK/4Xb9dv/rmOVCZUX8UNSQJVjqbSg1ZSvjbFFqprC/v
 Y+D6/OwyN0kt8XmT2FAIUDbRzzzHc4hRHXHgTuDXNE8NdMLt765apnqNWiwCQddXEhNExytpJ
 +2v7cwY1NVcx7yC/D68QwvaA6718Zk40rwvka2Z9gF0zYArY7cUNmjb/hvbCiMKnVg0dZpiNm
 Fkusd6y4HDQp4Stk0GJ43cZcL8GcXCQ9EMhL/Bs+cRwC1Ozond4+Ul7AYOZt6M2NQRzRpV/eR
 uMkR7LVejqag9rymvPeSewjc5KRDiQdcjzPWaApuN/BU7mXw35yEM27TibZJYcBiq5EnkTX5X
 oJdsClYkrNCM4Z34DTsl0KeKslj5t5RnsAzvRMrZ/w55DIvsB97W8wuOxcFtMB9s7n3BiYjed
 SKkjmSSpdR3zj2rZVNpxyVgRD+qM3TxFP4iGZZUlqh/sCWF1m/Iomotg4y8ps4lYaWA2Ly3xQ
 IqFTfY+qYNbl0lIAt1kX4q24kzJCdp9Rehf8TB17MaY2BN57awSe3W0ZOKmHuw+Bjg90v2H1e
 PdZp2xUHFuP2/xmCQj2LhvZqkdNjkrSR2Z8Qtq1Qju5oHC7FuKUS8tuIj61NWgCyrjTOqNnJ+
 n5v9Mwb890wIbTYGFxaJppvnLk0rvuHtCMBT/PXFLBSLgDbDCGlltINEwBkp/bHvorP8Bhjn5
 /eXjAy8YITuVU0+LFMm2WnWAT5t6NOXNmH3umf8vWIBQezIMwan69gia1z4YpoxuP740O9lB8
 fBMtp8X+EyttPVpyC2ANnE1ChOr0sT4h7qRkWMk2rvJKW8G6qWQPyuvjkD107AKbxyXJE+TGO
 Mm4SSi9wFtzWElbJ7acdr6DFMshT4FKc5oocfDdJ0sD1OsmhP41TNCobxYNVutTllai/Un6Ne
 p3gpNG6/u1+DaFBwOuXmaI97pzgDNkHWcMoP8hPL9J7PO6hlM0IY/B76sjkCWP5ZYT33FXVI3
 xas4XlNhn7+H931tYk7BxUSyAf1Oxsu+oFjfG0MtnxhLh3WFLjy2z8CxH+NwlY5ijEZMQqndK
 1JJt/LJfc4SLx2H7wn0ZAHBGPG+4CCZ0+T9a0xHHkwDL2DrJ7h3wCHn415gS6bnwZ/fyunU77
 M65xWzTzGhzXFIcv7XGFb/eUGfQdU9E+utKPOWTQqBVDrv2GuF4OxDy2Bvg7R5h9rojSKeZFN
 6ShiT/QWU2xliQLM+F+YeYOosxXZvLLqfb7LftzB7y5En0A1AqNylLi4zQhcMuuwqNaqXUbnf
 fEMRAp4li0pYO8GGLPHMejHaws0zlkZIaqzh4Fb3wlF78x7Z/Q8xZHeuA0aMwqwPjbMtt3UQe
 Gm5Yg/iulk9zTUu3VWkZJKLVk3xQh9RNieOBXAg2loV6YmjKcRCh1lcn2ttCytJmqQvsL/9Sb
 aNnGYom1eMN47HCH/OboNnomeTYAvAb+zv6fzcvfU8hMiM8ihwTtw7OPtmB2Jmh1N5Qd/MZOt
 TGz5PFNU22F2uFi/XYOZCAIn4ZKMaA4qDTmAnTvTq4IvFYqlnBE5gfXWeLZ2G3LYz2snnaTz4
 iQxFGwhd60iN9K1KwnxLoxqRGWx5HAZwvP/qPLAPCAPFqBRlxddF+/j0dBA7FtPlmveB5scYH
 vkhsUIr3SW/H1+d1YpFyMWPdeF85BR6fpNbhVwrxU2TLYnxstRy1swOtBtbutmzW0dQ2R2fc3
 lImQTukdlfIWB4gpjIgTjMvO/s5ZIv0jl0n4iCe94XmL1REpxRWCITOskvsuxf/pl8SpvyIl2
 tEBY6GXsA4UpY/KOAxWtzTS/glHsyeualbBh/7Q7wkSRR0yl8CuwJXQCngl4ZRCk0Pj/F03tf
 s0wVQsJCLLJSTEw/n5W0MS53IxD5/YS6nhnbXmuvo63mCHwfWTP1bbXY0dKhFRnS6of87mzeA
 upaNJ3AY+uJDFRNm3E+ZthH2xov+wqKWMVDqEMPq14C5rrD2OTGs6Qo58t4WWBgf+E4It8oic
 E/2LmeKwwwBH5+auv3EQW20eUxMyFzWkCNQBaJ6/lX9Ruk/hxx9BQHlXf7WaXCbOAaBF2UR7D
 6XK6GhwqJL8llweAgUbsKeb70ux1N6tJjj50da6dSegy/uhx13VURO0ZDpEzFIaw1SeWwzu3t
 SY/RB0LWuht4OkKZIWtdNkdCrPkZgKfYHqB+pmD/1fYkYQ2GOKjgPAMxD/WUYS6IYOdY+Rgv+
 GLOWP7KhVITRR7c+vcxwJFoKoyyI4zpTVRvGbwsj0r2J5ASDiMV/rVfRnYWW5x6RucijomMf/
 a1O24C8l92zlAsZlOAwBSvPQnaLH+HJaAtxo6DpRx2q7T+Q9Y5SVsZkXIJlY+CrBVP+r43JZv
 6D+EhpZhANWURje6BS9boSUsDK5KDHu33h9u7kXyPwSXJ3Ry+LWiZBU7rG2i+MSPG/bKUU/w3
 nbeSEyInI4h3jCHgr6QFxe9Ih10bBpKhOMchkaVfU8uET2zC7ce94v0EQ5J9isytsTPkBTSBe
 lK7IYrs9NwO+g/UXW+9yZQeDZUt0+y3KRBpcQTkOi726Vp3o5+EvAkCmxrjwVcBJMHvdtZ62H
 q6OGC1jKVXCRHLGdHnHJGHI6lj8Ppkm0OybJFjwLSEOxnWueBtd8CNL9jxFoEja29VGBUc1OP
 rQ1EnzdRiU2y+JBPG5tp3lLeJK9e63/bjVaH7MlvxuIeMSwzBXQjJdnYD0otjKCN5t+jG5Msr
 dqNohD1h0vxv6+PK2zIy45fzL3O7uNuMPpUodD3aE/Nn9yN0VRFk0kLi+johlGzy6ZG6w08dk
 Sn3yvvTVgbG4iXIp/z28t5byjSQrwpI8FGLjQq8QVqfGdpRcRWLmYZ7D2B9zg1Xshrs4cwhZm
 DMCCFe0h3hzwxRKYAEYrXLjumjYNF7zmWRD8884ON9V43XW0oMYeWOUfsPmB9kr7UEwq7AWVe
 ilVUHN/5cC9hNr/pgtc/Mp8rQWTHcmyFxVADIwCV3dhoFhwtVxsLbxZprjhLQlg5F/1zGuT5d
 y2Df7tvesuVA3F1OsyEjDtpJI0g7eng67hh1ddLyfoH2z+obl4N6EsxCwSdwcKSnWqDqROTig
 EsbyyGDQYFtsNpD8skE7xbILIJg16feRLz+6Vxccs6TguYbVoDn+9QT0c4HPsJ+umSUdE1a7v
 bqDQRuk1RQJy+8WExQY167i4kxTLelwPA4jBRBvOTBV097X+lvfVnxXgpsNdsAZ9tGwWP8CeP
 8nFzjPS++opfENLt4Z68qF9OQmpJ7E4uTxEQLCk8cKfxsM+C4cVooPlihBWugRZTqzu1usmUj
 7TiCYHi61Dyz1oMfQX1Ntt4Kedb+HaIFjYFfKPOVe+A9EQe634+8z0m3JbJMw4XcydcbSGzRa
 /aIicHIRriDI/8fKHFKnnXmwx9Ww/SYnk8by/yFN84U6cqr3zKonHdtdcKPqvhebI296Zi9Aw
 rFTwrv2EvTwsCWj
Subject: [Buildroot] [PATCH 1/1] package/eudev: drop unconditional
 --enable-kmod from EUDEV_CONF_OPTS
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

Either --enable-kmod or --disable-kmod is added depending on
BR2_PACKAGE_EUDEV_MODULE_LOADING since commit
46d9fdff48c106c22f6d96cad8b9011f28baf653, making the unconditional
option redundant and possibly conflicting.

Fixes: 46d9fdff48c106c22f6d96cad8b9011f28baf653 ("package/eudev: make kmod support optional")

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
 package/eudev/eudev.mk | 1 -
 1 file changed, 1 deletion(-)

diff --git a/package/eudev/eudev.mk b/package/eudev/eudev.mk
index 94634f4405..4510536eaf 100644
--- a/package/eudev/eudev.mk
+++ b/package/eudev/eudev.mk
@@ -13,7 +13,6 @@ EUDEV_INSTALL_STAGING = YES
 EUDEV_CONF_OPTS = \
 	--disable-manpages \
 	--libexecdir=/lib \
-	--enable-kmod \
 	--enable-blkid \
 	--disable-systemd-hwdb \
 	--enable-tpm2
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
