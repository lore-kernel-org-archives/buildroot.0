Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36390606A686
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 06:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=grR4/Wjt;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=C1KpqM57
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0CDA5404A2;
	Tue, 29 Dec 2026 06:36:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bTh-rI5AHvKN; Tue, 29 Dec 2026 06:36:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 317854047B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798526206;
	b=clD4mNourwDVvD7RWHFNMDReU2ZClz2nZUAKI/no1kOyAjw2M3IJzKp5z6O1Fumc27H4
	 75u5dvN24dGPkExT/P13XF8ZcuHFa0whRsfwYJJiT2rq/Z2V9XP1mFIKgf1E0XyZ0RGdo
	 i0BqodQBvQASPJ3UDZKrz09cmG2FlPD2+RemuQurNCOiSah/6Jv5QU9oTFDL0MHaFEALb
	 oK9v80OA461xv8+u0XZWUxgEaEGC2UZVaobtG8LLgwZ7/UsfsrSAvy43tqYhU35xvhUh/
	 i0Rfd2har17R2wE4Dv42zS991vng8T7cSKb9j2xCGwMEWUWCCPcSHCLV/To+2E+8YvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798526206;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=yHzt1AtR/Nk7+2EKQcdNYAP6kUY+pFY9QXfHcou5Kqw=;
	b=Z5rttoirV5YMDaNwbWXwQcEW40gGZkztlVD9zLXAY+ljsz4lafN1pY7y/BfjcHkfHcDq
	 TIBAzm9wauXlHL+OXryGnRpKb6sBH9GxANuheTPGp313n1f2etAdufoB6zEscnkw6/S5K
	 lP5GYzgjS2uV1X5nvQdJ0gAnsoWLvO6Im3uxh9oYo+A5eoByFqTuo2xoBx8hYFF0fZspu
	 G+Up9T2JIKdUKh5T3RK4zShnTTwGRyo2YrqqBp2MikrlFJeqMZvcp0wLVNtzNDXWqkcFh
	 OEBLWBuS2bUXAm7CgbF6p1EIEYWgXC2s+LwPseCnJm6vX7gvmQ1+0fwwwtrmBqyuBZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798526206;
	bh=yHzt1AtR/Nk7+2EKQcdNYAP6kUY+pFY9QXfHcou5Kqw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=grR4/WjtWD/S4EueatnVznqfT/dBc46aMdq7Gs3glznuV0BFMS1VTsJ6RXyzicM8F
	 Hv05LwzIGQdthUhpiT5pq+iJY0WEIFN+5uNrxoulxwJ6P/V/FC23ueHjGFmIpV9xXW
	 H4w9AyYVYUFXRvb7UcKo+Lc2CMJWp482o+AEfO2It+KcTbc8eSPqPe3nWyHTO8E8IM
	 XDgkZuGcG2wILSTnlFBYqmTVsgthFvFbMSiRza9cGaajd6JM6au7TpCA9uqXOjrCSO
	 PUlkGEyH1/Db7rZudYKoKX9A/U8zu7QTYjsZfSoXelWYu7OTVbMQZVeLleWsY4qdp5
	 v3xsfuveCaKqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 317854047B;
	Tue, 29 Dec 2026 06:36:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C59E9A0F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:36:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B6FCF60688
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:36:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rMxbeG6-SCGd for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 06:36:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1F968605D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=115.124.30.113
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=115.124.30.113;
 helo=out30-113.freemail.mail.aliyun.com;
 envelope-from=cp0613@linux.alibaba.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.alibaba.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com
 header.a=rsa-sha256 header.s=default header.b=C1KpqM57
Received: from out30-113.freemail.mail.aliyun.com
 (out30-113.freemail.mail.aliyun.com [115.124.30.113])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1F968605D2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1798526179; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
 bh=Xc2e5gf3J9mITo6qSSFKQHDSG1OmgRFccPva/yYjico=;
 b=C1KpqM57ViO4yiYBHgcEM95gs/icn9Ty4bL19u2eE3aPf0kdpyJlxfEeYvX0AkbVMVlzxLjbTkNmvWipKu793s8dKnKX7iFJUc5DaWMrMsmsIHskuoUNddxH3iOQTP9UNGRph/OV0NoAkVZv+y2dIdpHkHA8ko6j6vTX79xcKDA=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R191e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033068066194;
 MF=cp0613@linux.alibaba.com; NM=1; PH=DS; RN=3; SR=0;
 TI=SMTPD_---0XJ1glmG_1798526170; 
Received: from DESKTOP-S9E58SO.localdomain(mailfrom:cp0613@linux.alibaba.com
 fp:SMTPD_---0XJ1glmG_1798526170 cluster:ay36) by smtp.aliyun-inc.com;
 Tue, 29 Dec 2026 14:36:16 +0800
From: Chen Pei <cp0613@linux.alibaba.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org,
	ju.o@free.fr
Date: Tue, 29 Dec 2026 14:35:57 +0800
Message-ID: <20261229063600.1007-1-cp0613@linux.alibaba.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179829981496.3125045.15844518767344045775@benettiengineering.com>
References: <20261107170309.1045-1-cp0613@linux.alibaba.com>
 <179829981496.3125045.15844518767344045775@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/ndctl: Needs toolchain w/ glibc or
 musl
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2l1bGlvLAoKQWdyZWVkIOKAlCBleGNsdWRpbmcgdUNsaWJjIHdhcyB0cmVhdGluZyB0aGUg
c3ltcHRvbS4gVGhlIHJlYWwgY2F1c2UgaXMgdGhhdApuZGN0bCdzIG1lc29uIGJ1aWxkIG5ldmVy
IHByb2JlcyBIQVZFX0JZVEVTV0FQX0ggLyBIQVZFX0JTV0FQXzY0ICh0aGUgb2xkCmF1dG90b29s
cyBidWlsZCBkaWQpLCBzbyBjY2FuL2VuZGlhbi9lbmRpYW4uaCBhbHdheXMgY29tcGlsZXMgaXRz
IGJzd2FwXzE2LzMyLzY0CmZhbGxiYWNrcy4KCkZvciB2MiBJJ2xsIGRyb3AgdGhlIENvbmZpZy5p
biBkZXBlbmRlbmN5IGFuZCBpbnN0ZWFkIGZpeCBuZGN0bCdzIG1lc29uIGJ1aWxkCnRvIHByb2Jl
IHRoZXNlIGludGVyZmFjZXMsIHNvIHRoZSBjY2FuL2VuZGlhbiBmYWxsYmFja3MgYXJlIHNraXBw
ZWQgd2hlbiB0aGUKbGliYyBhbHJlYWR5IHByb3ZpZGVzIHRoZW0uCgpPbmUgbm90ZTogdGhlIGFj
dGl2ZSBmYWlsdXJlIGlzIHVDbGliYy1uZzsgZ2xpYmMvbXVzbCBkb24ndCBjdXJyZW50bHkgZmFp
bAoodGhlaXIgPGVuZGlhbi5oPiBjaGFpbiBkb2Vzbid0IGRlZmluZSB0aGUgYnN3YXBfKiBtYWNy
b3MpLCBzbyB5b3VyIGdsaWJjIHJlcHJvCnNob3dzIGEgbGF0ZW50IGZyYWdpbGl0eSB0aGF0IHRo
ZSBzYW1lIGZpeCBjb3ZlcnMuIEknbGwgdHJ5IHRvIHVwc3RyZWFtIGl0LgoKVGhhbmtzLApQZWkK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290
IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxk
cm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
