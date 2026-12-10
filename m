Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790C6606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 11:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ChIitKdt;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzcq1QJf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 425C680A84;
	Thu, 10 Dec 2026 11:27:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iexjV4KzcejW; Thu, 10 Dec 2026 11:27:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 546668091C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902053;
	b=A5om23ho4ZoUPojqc6KuCz3HokaYKDgf+oXB/lO9+Plnv9RbQcFXCZ80K/QwBGnAQvlU
	 KFPKsIIGyo0ceEgwgvu48XhIwJdWyZb2SwAsq+umI2vvG9qsm1sArf/xrGo7JxCjWLSGk
	 qx2Qy7lsF31H2+cU+F+J6IrGPHVJpGXpRTTaVVetld0BQwA/sC9fFqRLl4ZQhiNvebhvO
	 23d+2TKdQxvbypC+J2lP1iUcnj/LAjWf8f+8NqjdJhWkClnAcopsVLZco7EaQYNkSR+HO
	 hGai0L1Jy6T92XJtjkqBYFq2rdKTqoq1bhrTPbpT045fS5ZKblR3HiS1gI+fqsqmaJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902053;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Organization:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qTsCyIwXLI3e5ePIkmAHzc9ysEL7UyDE5pz02cJCSUI=;
	b=e5IMaxKeuGodmPA2DhfDzEJwvX14YgEtWMcdxmU1XY/9XDon+nPsF5OV34OTd1KyE242
	 ZDwQQQEcmWx0TMbjt3cA3AtoxMg6XeyAu58uyAjt/duOe+Ip53LZ1iZIIfMsmwJr5TMw+
	 8MirmuJHXqOjMdidDVKGIAORo+hEM9H28AwPAujLLDlcbot5jHQCiHCPdxsNbz8OO1L63
	 aFqL+Ovjwht/XXzN2g1GGxVfMeM/lAahIQ2OVadXUI4ljk70w5MoK/bWCw2KiLfED6+/q
	 9Amc9j60XX9v4wgbQeDdAI9Lnh+wHVuE3S9oOsdIl4yqd1+/DvCMYJjkjxpjydNUmIg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796902053;
	bh=qTsCyIwXLI3e5ePIkmAHzc9ysEL7UyDE5pz02cJCSUI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ChIitKdtFjYoItVNwJgnHqGCazoyTb6Idc8O+20/zk+hO2QgCUQ+Br3Q6duvfYoZN
	 BcptlRFZCzUf+k58t9ZLQESyuC/edPSyinOseDXnGcwMFmSxrfwIOcYO5jfuZsZsY2
	 H22BRadRAqf4S/W1Zyphorzh2DotjWyp0ZZTj38Jexf/YJge6yCON8Q4e7jCnPN9Fi
	 Cwxdg8OG3vvynEqtkhHcWc8MmjWxTMStbf/MhEZXLkrmmri/tGi0OmqXwXFxET+IwT
	 vGGCIidX0yPpkB9Ww8UsD9h1AunfOtsCQuTZjtyMCksGZc/opBQ35oFtllP+XP7Wso
	 VAMm9/oxI2Ewg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 546668091C;
	Thu, 10 Dec 2026 11:27:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A22C8111
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:27:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 93D3E6085E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:27:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id THqKOLJ416yG for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 11:27:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B884E60809
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=lazzer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=yzcq1QJf
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B884E60809
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:27:30 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so17110166b.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 03:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796902048; x=1797506848; darn=buildroot.org;
 h=content-transfer-encoding:organization:content-type:mime-version
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LRLAcQBHv11emKfgmcOPnX/4PI4MV7w114uywNwSb2Y=;
 b=yzcq1QJfXzKFavWS+ayak55Dt1dzAYncoQ4l/ciRhi7z0yRJJPHsZXdIQ2/otyGhom
 k5tQ750Tmyhs2O0Zx5fkBOVzeCNnz9+O8BWwQXE+00a3tvC3MtaYsbOeOn8SaxInuE6I
 rkik6kgth37AW6w+kxA7TfF2tUxA+yZpiEIT6hmqHVceCCGQvLU7VonWiTnDucZq2e3k
 AABlgbDllUppzgZKrmICsBFBdBOpY/RyWJnnn0CRmPkJFAsSp3vzw4wMzTMv9mHjt+40
 CDCkDNbzVnqGKMXiDomLk8wXWGp82zCZYRJsXqkTNsqmCiuMkuir7qHOSz1eaUHaqYHl
 o+6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796902048; x=1797506848;
 h=content-transfer-encoding:organization:content-type:mime-version
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LRLAcQBHv11emKfgmcOPnX/4PI4MV7w114uywNwSb2Y=;
 b=H4xdG9AowMCdyDgYLqLg5FJKLD2O+FMeniy0U8/4LZUNRNgjaCBADqlmxo4mIq3ua0
 P/lo+ge6dzBSaPsmpGt//jMv9lT1Ox/SM7nJ7L8WCrvm0jMRFpUDp9GVr0qB8iC5o7jp
 cUEjaYHpiKT9QMiNV0nbV2oexKRD13MoSBJUtZfbA0vgiWenLoUZruBG5XVAIs6ljgHi
 +/shKlkg3kEvK3p/6VLanPSVpU9XZgws+TP1KhX4ojdewn7PExbCPkb92UVekttFQzGV
 4Q0ANIfy3PW02TvdMxIQ1vHuno3OIc53+puXNleneJ3L8F/UtklmCe1rSPnokgtR431m
 rwpg==
X-Gm-Message-State: AB4q+uFoOCM4/ymDOvvFQRurLFXQT+YxXaHNkNBn2ispydIyoJHsRqmw
 hLBMGwQbibNDo+pk7kWcvEyB3a/fUE/K5bAAIbRaGTl86M263C1wgw5+flLZhg==
X-Gm-Gg: AZFdTZduKKthY/mWfSxsRVHAip4cGd0Vhz9uKK5coQFbavAWGd4/7S0tDU4yGF9Oi1z
 K7X3gxExaxhl/wi0bVBOHDaQ8X30Z0bj85C7QetaMCSJJxHdd6b1p7CT7DbkTuCpuyi5L+/pwdV
 24sRe0XX5SjPlbe7we3w0nfPhaxtJVbWJTVH0Gne4h5jvsPZ6kcKq7zqXqpbcfCfCkYtBadrfll
 mgMdDIZzVIOI3mT7cs9xNf8KzJDKwFrLaVYRVYpIJIoAQL7bp0624+gAg4aWS9IbGIwsbatVY6h
 /JFJTC4iOYxE3tTdP87jDRVlefVLlu2kMmf27ADvg8CaAwD+K0JHUwa/oLm9R67EuUtQLxw++k9
 DtfOBKXKQgN3nWy0r0/iEBgk2A6QU7k+4omnXJZGSWy9srPecQku3mJRDVSPNps5d365YV8j9RG
 g7qourCsUPDKaYTj2g1HAo9tG3QR07kx5rsarhnvU1vRcBJxrw3RFf4g6BTX77MPhPbQXDEZfeA
 n30HcGIzwFXp+p11QRT15FhMoR5zbqAD7vbvW/cVizUySO7K/fxiEKQX+gvtu+G5E1UxIGF4dFL
 M3G3H4kuVj1mfgZrHr1nA0F/RIIeBgSWWLAQQXWsJacY43CQYp71QYxmEm1rq/BzgA==
X-Received: by 2002:a17:906:9fd1:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c5596244433mr468467566b.37.1796902048384; 
 Thu, 10 Dec 2026 03:27:28 -0800 (PST)
Received: from tollan.addiva.ad (h-155-4-122-0.A259.priv.bahnhof.se.
 [155.4.122.0]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bc7f39sm174772766b.16.2026.12.10.03.27.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:27:27 -0800 (PST)
From: =?UTF-8?q?Mattias=20Walstr=C3=B6m?= <lazzer@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 12:26:22 +0100
Message-ID: <20261210112624.1397563-1-lazzer@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Wires
Subject: [Buildroot] [PATCH 0/2] hostapd,
 wpa_supplicant: security bump to 2.12.2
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VXBzdHJlYW0gcmVsZWFzZWQgMi4xMi4xIGFuZCAyLjEyLjIgYSBmZXcgZGF5cyBhcGFydCwgYm90
aCB3aXRoCnNlY3VyaXR5IGZpeGVzLiBObyBwYXRjaGVzIG9yIGNvbmZpZyBjaGFuZ2VzIHdlcmUg
bmVlZGVkLgoKTWF0dGlhcyBXYWxzdHLDtm0gKDIpOgogIHBhY2thZ2UvaG9zdGFwZDogc2VjdXJp
dHkgYnVtcCB0byB2ZXJzaW9uIDIuMTIuMgogIHBhY2thZ2Uvd3BhX3N1cHBsaWNhbnQ6IHNlY3Vy
aXR5IGJ1bXAgdG8gdmVyc2lvbiAyLjEyLjIKCiBwYWNrYWdlL2hvc3RhcGQvaG9zdGFwZC5oYXNo
ICAgICAgICAgICAgICAgfCAyICstCiBwYWNrYWdlL2hvc3RhcGQvaG9zdGFwZC5tayAgICAgICAg
ICAgICAgICAgfCAyICstCiBwYWNrYWdlL3dwYV9zdXBwbGljYW50L3dwYV9zdXBwbGljYW50Lmhh
c2ggfCAyICstCiBwYWNrYWdlL3dwYV9zdXBwbGljYW50L3dwYV9zdXBwbGljYW50Lm1rICAgfCAy
ICstCiA0IGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCi0t
IAoyLjQzLjAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9s
aXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
