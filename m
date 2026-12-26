Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60C0606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MWkRBIvQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BoSN0d4V
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B0EF240712;
	Sat, 26 Dec 2026 15:47:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eXBZ6ODmp8-K; Sat, 26 Dec 2026 15:47:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E614C406DB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300074;
	b=hpAZ6iYzjkS5cKyqM51L6xiKR1iVHZf9bc8Ngr1XR1aZa6hsXb+MaKDTbzhuY4PB3vn3
	 JqeuzL83/vQxmyrRD5/qH0XCQkB36wJkdMq/zHwy9+F1NdujSqbOJ7/scwF+uDdwVH5se
	 ChbvuViN7wOQJEMPoKAePxGk/77UXYMNyq5NSpjmT6lDIeBKKb7h3ZPyOVuawlas0oUAW
	 mEjltyRp32ceCcSqRebD3G/Wsj5v5gVrYq4/zPugWNAp5DEI5TH5GLQFmAqo1hIExCcUC
	 ldVU4lNiJIkTOI4Lla6Px0Z1jhrs9IG6Pa81m+A1Ub9+wGZfuN7TYA4DhsNgrSyWqKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300074;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Pp0k62fk89g4X1cFL2jqZsMhEeKRXq39cQcH+7ziL3Y=;
	b=Z0YLFhKRcTq0QxiMVK7aBqT3WxUNJy9fhn7PedclHh7sps57T3xzVVIopuvusl9Bth1W
	 ef1ItMG4I2UJitK5mV7/QfVCGe+GTz0DGajasH/cakYogWhJImPPnzxQjywVAS1en8Shn
	 c6tQiNHR581PW3pjzNRggUljreI8fXens/BBWqeFqm/mo8qoEWXh9IzAMYmdFcqr4GjGy
	 tvi+cjVFZzQYLxFziHtGWFmzJyBWF6KEy8RelS7BO5dRUFExsCLs4Wg5GFWOAM66S0J2g
	 YP00vzUlRT8EQ+HzSIy/Wg3jtEW19BjFSWlv5cCwT/DEO/0I/N+j4gBMeYZReuJ2VxQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300074;
	bh=Pp0k62fk89g4X1cFL2jqZsMhEeKRXq39cQcH+7ziL3Y=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MWkRBIvQ4dDzykyQjH5lJUwFeKzn8HNc1N9fn6QfagWYpo4HJOjFF3lObQZzEJ8Yp
	 90Qi/BuJsEp3BbbGLm2hrbRhHgFCbwHuULRJAAh4pxGopltmFmurygrCYRAZs3/nWv
	 TH2Zgk/M+7PZ9+EOfGVrlW5hUifaYu/qaiZBpQFVhrsKUaP4nJCZHldCUgzBhagrUe
	 g2Oj3cKYM5tzHFoWvwE/OIMtKma7zZDgBedC+MzLY3Y7kG6G6tnd9wOewgWXL7/DYm
	 PbMhf/q1BpHV+AGlH6YG8GOSPM5wQ+ws5zVhqIUprUHf0kSc+IV0vtzLOVUTySqeF8
	 E9RopOo8B5Sig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E614C406DB;
	Sat, 26 Dec 2026 15:47:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 779A075
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7564A60616
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vbdcECL0tZHy for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:47:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9930A605D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=BoSN0d4V
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9930A605D4
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:51 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTzqx8Dlyct6mhTzrxIaII; Sat, 26 Dec 2026 16:47:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300071; bh=jL7nyBXMFZIcdV/eAoentHH2wI2+SycdhUrMvNVNGN0=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=BoSN0d4VIa5d/ijqANl1zwPp1vOaR1tPF6P9qH+a30IO2rWe5kWp4235caT7PVE2s
 ZButsl3LPLLpWkhTjVKIfB1MR4rQos9e9CulhrXon+eUxs8D4VRdr41v8Pqls/QWzV
 wnWiw6cIjSXWvGsEr5s2UIw2BFp/y0vMi+kLgmUfw1yKAcnpZHvMpmctJDgineazVv
 1nyA2NnejjTfVgvUExwMOj0dfBeM0AS/+QyjkHbm7XrLkWz6qeYEqh5x0jfg6jxJOq
 IRG6Uhe3OJSRAvL9j7tgeII9A1cEWkEavM6atomr8hbA2rhhVK3YkHayQz2fHD2AYO
 Au8ysHi6pnAQg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261118080823.387880-1-yegorslists@googlemail.com>
References: <20261118080823.387880-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:47:51 +0100
Message-ID: <179830007127.3129963.16305298874504366697@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJe9fyRJQzoeAFzZkEhq9Ze28Gqg63EuB4VoT1nUtjBoQeWc4hUB238IWV3izSJkMcmwDg8kiG3D+SdHsIdVho4Vk3yfWOl9Y4ZCnuyek5zS+nY6LiQW
 bI8srR8gmU12Bm1AfT9BPkgj4YMXxTg110BzlGt8A/lfEzjjdv+/FM3TKe/i6v07Ft3woBqPFwknU4a9BbFG+yIoq84ZtzlfO0fcnfpAvVzKWFTv6PInZVtR
 CndHhhM6YerC05bC7lzXtIN2uQ55rnWsIBrZNlW+rZA=
Subject: Re: [Buildroot] [PATCH 1/2] package/uftrace: bump to version 0.20
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +UFTRACE_VERSION = 0.20

I reproduced the implicit basename declaration on 0.14 with x86-64 musl
and GCC 15.3. Version 0.20 built, and uftrace showed main() calling
add() in a small program compiled with -finstrument-functions and linked
against libmcount.

This test covers the 0.20 bump only. I haven't tested the separate
0.14 backport Thomas suggested for LTS.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
