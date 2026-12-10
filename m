Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF86606A68B
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 11:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TC8g6kpC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/5gc3lE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2CCE440C2C;
	Thu, 10 Dec 2026 11:27:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id czstVvUoRLBE; Thu, 10 Dec 2026 11:27:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 287C240BC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902060;
	b=AHBoW5VLkhHXJ3etzzXEVVOXMOVZUS9N2j88K8Bpt2/2moIA5ZIaJQYzCPRw8rriVAWx
	 MY5+76TzFUwzoGluDNP2vg1qGSQl3ERfsswvcYq+9IJMtY8ZpHafNwdoejxL1pauOM4Kt
	 LMZogUHwyRE0u/IW3BYSWOjqt93oNSDoOI1phrQT243ZMoG4vEeiMVK5/y/mOaWJg4mfM
	 cCBl9oO0PWOl5v42zlUMjchJIVz/ii2jFbY5FWoVsDxKTjbBfEhWv0IzoeHa4rZRhwTf+
	 OaUJ211JuL5oU0oD58vMJVjyXPchpnIbdYI1wP3L+1UT6eUwRP6kN3G58lAtr3fCNDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902060;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Organization:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=WUrN+8EkgauAOmtaBM26QXzCYIzmPheDCrsnzqKF6n4=;
	b=CTxCjtN26ggZeKC8Jo5yQPkJNoZ10KP4ogH4qiZc2CxLG8thZhJYjmBW82sSJU0FA9O5
	 VReMACCyvqasp583zhtwIuGl3Ui6wmcj+dxg+nLCNThhOVR6vEFQRKpLESTg2um1/psyz
	 ePyzvsqhVLzT5IPBqTr4Upoms1QIt5l1WZEa8VQDGpBwBUa2KqZAHxlvnhHd5opfcuOfv
	 +9mIFVLNcMPJMxInyN2lEHJw3hNkp5kGB9u6U++3P6L6YuL0gVvryKjdvl6GwLwW28ZwA
	 us5Ysk153wqTEcQloVKPaQwFREMJtK/51OV2yo8J5fp9YLrJQityTWg1MMOKmslVurQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W/5gc3lE";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796902060;
	bh=WUrN+8EkgauAOmtaBM26QXzCYIzmPheDCrsnzqKF6n4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=TC8g6kpCt1momjK46dB8aTrztO39Fe3aG5FSciJceOOGMdnKdf28Nl5y4TU6iOxO2
	 /sc22TW4qHY0fGnJ+ooKUej0BzVCwabtWt+V8PNISC4/20fhp78n4TEemGRpBlKL2b
	 Wuwp5V/vs1+JpHMKLHz2thKOCQlRjSd5zPMU7tJ596cagZe8MtWqNyXhUvm5WJ9+FW
	 CdCovlBPZhlN7AUctNK+iF2o4JwNCGmZjlWuT52H6fmekNvHA1Ogv0mgSihdKaHK1z
	 eF6d1YLR8VbJERAykiaObD6uCh7MohwxZoTlF01Q2fc2CmWdQyG55QG/4NSlsClmW/
	 6RBW5UggqN90w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 287C240BC2;
	Thu, 10 Dec 2026 11:27:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6620A111
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:27:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 57A7D40BD0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:27:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hHKgZq_oOcca for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 11:27:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2A7FD40B97
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=lazzer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=W/5gc3lE
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2A7FD40B97
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:27:37 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c55725f83eeso253600066b.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 03:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796902055; x=1797506855; darn=buildroot.org;
 h=content-transfer-encoding:organization:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=quFJck/3KTYUV3qmwFrR1REJzro9PwYhkEp1ZFcBAc0=;
 b=W/5gc3lExPYexQXdWkWsubZckBt8aNaawYMzYtDEDaoS6zrMZbu7tWJldY+6WZJuWe
 Ubeo0qL69zxDPrnNSP6fELQEkdaXCdSz552LomLRQyWQMC4Q98YFRJn++Ba4OUEAw8jT
 TXdsEvOv4OkmWCSp1cGSD+sd2NUVphLraUyc4Fsxu6ycKH1Bc0R9AXPyM6nMaGbuSIQe
 hDhOG5O6SWYCF51P5f/OcAYZWQHk/fJZPZdDUClAPmQCCTTyzc4eOlAkKeF0EROMubSt
 QnKJjPX165bH9pZ7vR7fCDOD6rswBrA/GaUgubzz5LkBlLw5yCpOYMqnC4/lMR2JKWQU
 GsNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796902055; x=1797506855;
 h=content-transfer-encoding:organization:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=quFJck/3KTYUV3qmwFrR1REJzro9PwYhkEp1ZFcBAc0=;
 b=wJO5/0vH1hk8yGuJ3rVwFT+ZOsoy+llhp141grN6NKLRJ3PN+pedDIS1Sp9OvSobrl
 hdged5CcEhcmZrBZj6yNFhGJrXVfv9Wao04CSfg3G0RPEYrBWa6MQsBRTwBsNzyDAyAN
 Qh3LpYlaitR+NJMrxaGILeqWgJ6fF7jjzrbxe+Y3i+MDET6TnCBw8GImgjGiUbvLBdve
 MuiCVccbm1/eZff8H8vLTj3GN2uNOZrXkhqPiSyzTo7VOMr5CiuxG/5YlqcSDQRPrl48
 CKVOzmZxsoOFUPTfIjuvIxSGXpJ7hf+CHHmAtS3lUM97U4OLsC4ZJzi76JJpM8xorGiM
 PZdQ==
X-Gm-Message-State: APuU4Z+q2hxWVB79Bxnvz6zu3nFy4hrJt2kffYlbFCs7D2fAaTu/9SkW
 E+cjKkR7toXnq5IADt2zHg97GYFmr1JKOqcnPnkhJvqz9BlQn4mpOR8mXl4vQg==
X-Gm-Gg: AZFdTZdEcHEeZoef9rpxFLsdoc8cKeOAQHuqsk5nhPXU+BUE/1Bu+7Yu0qmyno5GlKt
 QANSv8cokPY6mvp644k0Yx6J0V59AZ3USZXxR4LSxVFO3VCrvuxN+Jyqlnvix0r1hFi+Wp5FVob
 8X9gem9U+IfH7YOsP0zcwlA+RSUNpAXyz0zDP9kyDL3t/YUjqujNFKD8T3rHORK/+3yx0zcw+vy
 DDCzREHu3OwfKt44rlVFaC2g7WqJQXNjcULXMf+fEI77XEs1M2D9ealMoe7cUaXSOxUH8F+BXST
 7f3ujtUPX9kAntj2X0PSU545dMhYwXAeFWItYq6f7iM6HYnlITxLS+DGtk7UxjcnwJzpo0yQ0Ep
 v9w/QrMQlFzOfZKvfWbAKdWJFH9rDyPQOUGOKX/3/sazv9eHMdF83O8i/sLDrm9opBm5C29odta
 HFd7vcS1sAYeqdQGKUWGbmpYnAfx46JCTbRKb04OTUh8eCg6ZHEklwJKw+48u2FIWEEgI/YnKr5
 tc9VntLbzKnPs9eyqyKpR41rrAZ8tC6Xv1gNFVQWYvMSwigOkUWerzAVcSRdhCoLT5e2q8FqoCC
 fhdOJPaxttlfySDRhjTtN8n8bI3yAFRvs6x8hilNTz9ye7spjzRqdFFMebCvBbKK/g==
X-Received: by 2002:a17:906:2acb:b0:c49:b952:5425 with SMTP id
 a640c23a62f3a-c559622a5demr299732366b.45.1796902055387; 
 Thu, 10 Dec 2026 03:27:35 -0800 (PST)
Received: from tollan.addiva.ad (h-155-4-122-0.A259.priv.bahnhof.se.
 [155.4.122.0]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bc7f39sm174772766b.16.2026.12.10.03.27.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:27:34 -0800 (PST)
From: =?UTF-8?q?Mattias=20Walstr=C3=B6m?= <lazzer@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 12:26:24 +0100
Message-ID: <20261210112624.1397563-3-lazzer@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112624.1397563-1-lazzer@gmail.com>
References: <20261210112624.1397563-1-lazzer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Wires
Subject: [Buildroot] [PATCH 2/2] package/wpa_supplicant: security bump to
 version 2.12.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: =?UTF-8?q?Mattias=20Walstr=C3=B6m?= <lazzer@gmail.com>,
 Sergey Matyukevich <geomatsi@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mi4xMi4xIGFuZCAyLjEyLjIgZml4IGEgbnVtYmVyIG9mIG1lbW9yeSBzYWZldHkgaXNzdWVzIGlu
IFNBRSwgRFBQLApFQVAtVFRMUyBhbmQgT0NTUCBzdGFwbGluZyBoYW5kbGluZywgYW1vbmcgb3Ro
ZXJzLgoKUmVsZWFzZSBhbm5vdW5jZW1lbnRzOgpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcv
cGlwZXJtYWlsL2hvc3RhcC8yMDI2LURlY2VtYmVyLzA0NjE1Mi5odG1sCmh0dHBzOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9waXBlcm1haWwvaG9zdGFwLzIwMjYtRGVjZW1iZXIvMDQ2MjU2Lmh0bWwK
ClNpZ25lZC1vZmYtYnk6IE1hdHRpYXMgV2Fsc3Ryw7ZtIDxsYXp6ZXJAZ21haWwuY29tPgotLS0K
IHBhY2thZ2Uvd3BhX3N1cHBsaWNhbnQvd3BhX3N1cHBsaWNhbnQuaGFzaCB8IDIgKy0KIHBhY2th
Z2Uvd3BhX3N1cHBsaWNhbnQvd3BhX3N1cHBsaWNhbnQubWsgICB8IDIgKy0KIDIgZmlsZXMgY2hh
bmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3BhY2th
Z2Uvd3BhX3N1cHBsaWNhbnQvd3BhX3N1cHBsaWNhbnQuaGFzaCBiL3BhY2thZ2Uvd3BhX3N1cHBs
aWNhbnQvd3BhX3N1cHBsaWNhbnQuaGFzaAppbmRleCBiZWExZTk5YjFmLi40ZTlmMGI1MDRhIDEw
MDY0NAotLS0gYS9wYWNrYWdlL3dwYV9zdXBwbGljYW50L3dwYV9zdXBwbGljYW50Lmhhc2gKKysr
IGIvcGFja2FnZS93cGFfc3VwcGxpY2FudC93cGFfc3VwcGxpY2FudC5oYXNoCkBAIC0xLDMgKzEs
MyBAQAogIyBMb2NhbGx5IGNhbGN1bGF0ZWQKLXNoYTI1NiAgMDhlMjM5MzdlMTZkMDE1NWU1NWNh
YjJiNTFmNTFmYmUxMGQ4MGExYWE5MWM0ZTE1NDQyNjQ1MDU5YjczN2VmNiAgd3BhX3N1cHBsaWNh
bnQtMi4xMi50YXIuZ3oKK3NoYTI1NiAgNjkzNTVjYmE1NDE4YjFiZWVmYmIwYWIxZGVlODUxNmFk
ODYzYjE5YWJhYjk0MmIyMjUzNWI2Y2QxMTMwMTJjNSAgd3BhX3N1cHBsaWNhbnQtMi4xMi4yLnRh
ci5negogc2hhMjU2ICA4M2JlMWIxNDJjNTljY2YwZDZjNWRkZTA2OTVkOGY4NGRmYmExMDliZWEw
NThlNzhlYzI5NDIzODljY2YzMjdmICBSRUFETUUKZGlmZiAtLWdpdCBhL3BhY2thZ2Uvd3BhX3N1
cHBsaWNhbnQvd3BhX3N1cHBsaWNhbnQubWsgYi9wYWNrYWdlL3dwYV9zdXBwbGljYW50L3dwYV9z
dXBwbGljYW50Lm1rCmluZGV4IDkzYWMyMjg5NDcuLjgwNGU3YmUyMTMgMTAwNjQ0Ci0tLSBhL3Bh
Y2thZ2Uvd3BhX3N1cHBsaWNhbnQvd3BhX3N1cHBsaWNhbnQubWsKKysrIGIvcGFja2FnZS93cGFf
c3VwcGxpY2FudC93cGFfc3VwcGxpY2FudC5tawpAQCAtNCw3ICs0LDcgQEAKICMKICMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjCiAKLVdQQV9TVVBQTElDQU5UX1ZFUlNJT04gPSAyLjEyCitXUEFfU1VQ
UExJQ0FOVF9WRVJTSU9OID0gMi4xMi4yCiBXUEFfU1VQUExJQ0FOVF9TSVRFID0gaHR0cDovL3cx
LmZpL3JlbGVhc2VzCiBXUEFfU1VQUExJQ0FOVF9MSUNFTlNFID0gQlNELTMtQ2xhdXNlCiBXUEFf
U1VQUExJQ0FOVF9MSUNFTlNFX0ZJTEVTID0gUkVBRE1FCi0tIAoyLjQzLjAKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxp
c3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21h
aWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
