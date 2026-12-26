Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1B1606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mWM7RpzR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=awRx/PpQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 02A2560643;
	Sat, 26 Dec 2026 15:44:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rkJu4TnDLryZ; Sat, 26 Dec 2026 15:44:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 395FE60632
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299891;
	b=Fv1J7aydUS9C671ONqJ8UjkazSsFF+KsCNo6wP5nS9MQ1X3/KgCqaasN1MOtsIXH17kj
	 zJ0jjZufrHZqz+QIzRY2KYdoo/iud+cBIYq7pC85t0VYSclwKIK7UVrwxfWOlDyovyc9Y
	 v9PQ8gt3MvmSERm8NOMhqifNB5me4bbUTztTI7BjgPLUq7DGNjtvyTTsGP5qSViYKXJhN
	 aaElCx6W2m5DHWuHLcOKebbTxt3X0Az1h2mpmXgL8c1OX6kIEb/ZyuyTUtP+ldj/F7lMl
	 rrgKzqdNM/TMzuf4KFYJQjfwzyU4i77kMeAetIBQt5sNOdrclJS00CI5mLabISFNSPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299891;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=9fZXSJUObFev1XUS4epb4grmeFTmTVeerXidimr2BoE=;
	b=HpZPeqk6gx0XLvYHONkCJf2RF95022SgidQ03E1ry2QaxPM/4GNBgNwgBEHjazWbUWZV
	 xWpQYdQn6ZExW8kkeGmemASusB/upy+pkUV5LVv3DuzEJ5B4bmw6G4/J807ON7XCMcnY8
	 UwmzjrSx/mV3L2kXBgBcr9YVO9kPuVmiKQaZQGzDXO/8pSoRPKjDzyqWCqp+R0Azpu1J5
	 +BoyjlGgF8SaNviurxULbli4bzMGGamiD9mdwBEZpBoI3S45E4Dajh8yNUmtM+xafHBlR
	 rzSi9pvm6r1RIGqre49GgyB+wZ2tTRRbugkfWbuxwMYNnsCjm9/4DgoV+38+NWSBGew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="awRx/PpQ";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299891;
	bh=9fZXSJUObFev1XUS4epb4grmeFTmTVeerXidimr2BoE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mWM7RpzRIZYNqXo9BoUW9Y3+CXgG1AKUiwqQvVd8qI23suDPin8yQY4JfsZVynVI0
	 awh5mm9tG0b7TBuVWx5OhIhDuzFKvx7di/FaQMSabi9dsiTtAaOesdZ2EQ8QWGc3Vx
	 1ueafzgNEVoukP6Vv+1S79LEZWMdWBe49ClJ7x3vh437EO2qINdQSXyuYFitHzw1Yd
	 SoQTxK3OrmbAG9uX1VPf1i5KpxGtkLmEzfpsNfSXUUMUYqwVO0QYJwJNk2M8cXZmXY
	 quR4xIAAAKnMiurhHwKnFulMWF4ufz2EAzstXDsGrg+8wUfT0VlgY8Vm2VWmqtuHo4
	 VA8GyfyCizb4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 395FE60632;
	Sat, 26 Dec 2026 15:44:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B32BD75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A565860616
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u7TC0JPW1AeU for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C450A605FA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=awRx/PpQ
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C450A605FA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:45 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTwox8Cb7ct6mhTwrxIZlZ; Sat, 26 Dec 2026 16:44:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299885; bh=XPc3Y6h/l5reRt/bQm8AWjXPd/SrhUTp4tdYX4iWFCM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=awRx/PpQX/9/YHT39JoVL/GKEhiL7Ferd1CoOl9ayy33r1uUM0xBv2pDRgbyVLc0Q
 sGz4tJML59HBwFdi0jrvL7A4EdZeam5911qLylGWiMv6PGNBAzy5Ti5anO8lh4mEnJ
 IAVKr1XRfiMZuaJz8uZls7eTfDNVQXtXwxj+N2U2Bj7PhURuWfoTTv9yMHfY9Bg9ME
 bA5jvv56lRtxiBBm1eMVNd7NmHwm/iy/Yfj+1d4ccY2TdZDwmb7dVT0nj+IvKvdKKq
 NKO8WK6xto4+GmueZbQCdL5lbtiA4mynEMocje/9c7mshXGu+MByDYSHJMMgarpKFE
 B/QvxLBgLRXWA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: alexis.lothore@bootlin.com
Cc: buildroot@buildroot.org, thomas.petazzoni@bootlin.com
In-Reply-To: <20261113-libxmlsec_libressl-v1-2-8cac6c226064@bootlin.com>
References: <20261113-libxmlsec_libressl-v1-0-8cac6c226064@bootlin.com>
 <20261113-libxmlsec_libressl-v1-2-8cac6c226064@bootlin.com>
Date: Sat, 26 Dec 2026 16:44:45 +0100
Message-ID: <179829988538.3125045.10743759983314836205@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPcKGTukE46L9BHJMGYXPbIb5RPewDs8NYryU5WxVMzSfWxglignhWIrIAM4Yz5jjQTQO22nFjvStZlCBOYchrGl3cIc4x3sTVvHOE+xXeEo47hi5Mua
 uhFOkzCO5vb9o36rwcJQyLH2Lqt58NiCnULXrf53l3yGjt6JmjeZhdhR/nIU+AzjjsU46JDK5vhKjSdKxSlzdiCfSwPwxoD3+BT5JmSA8Un7JRs5KPFLfqfQ
 THr+XzIddcCP7xUngDVGrDIp1n8RcpSMOn0AKYciqUN+M692hWyx0Xg5EAFj2FRnRmt/0/NArY1Y/23wpVmjrg==
Subject: Re: [Buildroot] [PATCH 2/2] support/testing: add new build time
 tests for libxmlsec1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWxleGlzLAoKPiArICAgICAgICBvdXQsIHJldCA9IHNlbGYuZW11bGF0b3IucnVuKCJ4bWxz
ZWMxIC0tdmVyc2lvbiIpCgpCb3RoIHRlc3RzIHBhc3NlZCBoZXJlLiBPbmUgZGV0YWlsIHdvcnRo
IG1lbnRpb25pbmcgaW4gdGhlIHRlc3QgaXMgdGhhdAp4bWxzZWMxIHJlcG9ydHMg4oCcb3BlbnNz
bOKAnSB3aXRoIExpYnJlU1NMIHRvby4gSSBjaGVja2VkIHRoZSBzZWxlY3RlZApwcm92aWRlciBp
biB0aGUgdHdvIGJ1aWxkIGxvZ3MuIFRoZSB2ZXJzaW9uIG91dHB1dCBhbG9uZSBjYW4ndCB0ZWxs
IHRoZW0KYXBhcnQuCgpUZXN0ZWQtYnk6IEdpdWxpbyBCZW5ldHRpIDxnaXVsaW8uYmVuZXR0aUBi
ZW5ldHRpZW5naW5lZXJpbmcuY29tPgoKVGhhbmtzLApHaXVsaW8KX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWls
ZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9idWlsZHJvb3QK
