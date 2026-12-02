Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE607606A33B
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 20:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=datOQ4Xg;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=QbxvQKWT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B774A4EF96;
	Wed,  2 Dec 2026 20:54:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id acae3_djc7SV; Wed,  2 Dec 2026 20:54:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 859A14EF2B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796244874;
	b=fsDhRZnQpV5DMaafFUf+PkqU7hSZJp+Pqc792hVeY0HVK6EbCQDAwoHbfMNm7vVCCNAW
	 jF670X95NA01vFgcgEz1IZbbg+zDXqyHh0caT3MBlFmj3th20YtEY6Im/3cQyrTLv0UW6
	 9XfSAuCFCPA2XXedpTfow/nvxFuNpS3ESKvyKkUWXuPS/1f/M5nEAez5A5tsdwTeFMClx
	 nPAAwPW0qWR4XxDT2wHlKXPW8dlkLshQ3PaAWnV2UAMr9oAbFaP5DzElsZC0L78NxMnqY
	 Dh5GxOetlgn07u3QlLJCYxSgZ+kaC2/7TOsK7bENBoWtoLCLUgEwDhqJ/s3tE+pGedw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796244874;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=7vgdu8acsgkmTy6g3uGXi+25fSurgxnYMt/2wD0aqt8=;
	b=WdNZYkZ0pvFOZjrp0WmWxJr9Cwg6kTRBiAaM+Zy1h+cyW/4WuAxYbUx34cRcP84kjAss
	 S7U1hPzVDg72R97+2apSTSOhcQjPCahg5elU3Y43mlu+Rv9wQDnzihoSrzG+FBp+zyNOi
	 gMzReGyDmY3inUIqgREQR2kHoheazEnlFcW791UUkvKLrJ+cOu7vA9k85FUWo9XdP1EjA
	 yjVDSP8RQIXqVtMQnUeVj1SXDJcjiVcaiU58tdqPburPckE07VrS1KH23y1s6tFQ250ty
	 hZ3y92stzZva42M3VCIJhy1h56o3+AMMSmaSxYsGTetFuTJtlo4iFryNEqaDfDNXCWg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796244874;
	bh=7vgdu8acsgkmTy6g3uGXi+25fSurgxnYMt/2wD0aqt8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=datOQ4XgZHM3m5lD5DrYW5V/Oti81cxKcCQw8EKQLiA0FbqlrBKzoO20u3ycPkkKu
	 mG6tXaEAfr7SU+8gxuPSjvH+jLBmCk0lYskOMRSy90mD2OrfGR4ngg/3vRgfaA9HsO
	 yKIw6cWjhfyuhhz43acWnTXSt0s1j902P1K0R5Yq85X/2/K9xXDLfVIweAcw8tLdcQ
	 JfdUp9R4nX+/zNinHylqAZq+FsdeoCl9nxhzxl1Kozt3dJi5lJGLN8mIrKrc8jHX85
	 L3lUJXCqtfzsFy7qg9kD3Qitp7EWPRHycTkxpD4hhi86b0Ml3lmZ3CZA/e4zEEGr5Z
	 dq0ZFmHD1i7WA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 859A14EF2B;
	Wed,  2 Dec 2026 20:54:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A61AE158
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:54:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 982B34007A
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:54:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RPLbIZRoeOXJ for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 20:54:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8F00B400FD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=QbxvQKWT
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8F00B400FD
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:54:30 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=QbxvQKWT0K3CtNkfoAu/sJGdCwEXBEQSCrIFCq21Kh7s1swJQiVUFDy472xm+p0/igxNzaDG7e6Ev8npTQJRY/PQKcmqlGRuR/GqH+5UazqDqwoO2rrnRNt2c+r6xTqvdAI0oV4i789bWQTwHaOfFLXtcQ8MO7KmNZK/Krjjf3XIelwv15Cdwo5Psv+pMyuwc+u/Ufr3irqjtY9YFBik8O3RTI0ZTOxBsmnnO176vqvYcMozR823on0KjbwKpMngImB8r5eEUmjUZKFT2RNPFPyuUnbmhsF1sF1Ag+DVk027SxagCBvC9nZp90wkUzKQrOvmwI+hQu7gV5VZP6dBaw==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=DQ504NIkljZNB6M0+c+1x5nUKapUvRfL54U9O6MAvU0=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 940856552; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 20:54:27 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xYrLN-00000005Vqy-1Lcj;
 Wed, 02 Dec 2026 21:54:25 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Jan =?utf-8?B?xIxlcm3DoWs=?= <sairon@sairon.cz>
Cc: buildroot@buildroot.org,  Christian Stewart <christian@aperture.us>
In-Reply-To: <20261202164603.3778320-1-sairon@sairon.cz> ("Jan
 =?utf-8?B?xIxlcm3DoWsiJ3M=?=
 message of "Wed, 2 Dec 2026 17:46:03 +0100")
References: <20261202164603.3778320-1-sairon@sairon.cz>
Date: Wed, 02 Dec 2026 21:54:25 +0100
Message-ID: <877bhrxv26.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/runc: security bump to version 1.5.3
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pj4+Pj4gIkphbiIgPT0gSmFuIMSMZXJtw6FrIDxzYWlyb25Ac2Fpcm9uLmN6PiB3cml0ZXM6Cgog
PiBGaXhlcyB0aGUgZm9sbG93aW5nIHNlY3VyaXR5IGlzc3VlOgogPiAtIENWRS0yMDI2LTExOTEw
MTogaG9zdCBkaXJlY3RvcnkgYmluZC1tb3VudGVkIHJlYWQtd3JpdGUgaW50byB0aGUKID4gICBj
b250YWluZXIgb24gcmVzdG9yZSwgZHVlIHRvIGNyYWZ0ZWQgc3ltbGlua3MgY29uZnVzaW5nIENS
SVUgZXh0ZXJuYWwKID4gICBtb3VudCBuYW1lcwogPiAgIGh0dHBzOi8vZ2l0aHViLmNvbS9vcGVu
Y29udGFpbmVycy9ydW5jL3NlY3VyaXR5L2Fkdmlzb3JpZXMvR0hTQS1nMmMzLWo4ZzMtN2dwdwoK
ID4gSW4gYWRkaXRpb24sIDEuNS4zIGZpeGVzIGEgbnVtYmVyIG9mIG1vdW50LXJlbGF0ZWQgYnVn
cy4gRm9yIGRldGFpbHMsCiA+IHNlZSB0aGUgcmVsZWFzZSBub3RlczoKCiA+IGh0dHBzOi8vZ2l0
aHViLmNvbS9vcGVuY29udGFpbmVycy9ydW5jL3JlbGVhc2VzL3RhZy92MS41LjMKCiA+IFNpZ25l
ZC1vZmYtYnk6IEphbiDEjGVybcOhayA8c2Fpcm9uQHNhaXJvbi5jej4KCkNvbW1pdHRlZCwgdGhh
bmtzLgoKLS0gCkJ5ZSwgUGV0ZXIgS29yc2dhYXJkCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1
aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8v
YnVpbGRyb290Cg==
