Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B5B606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qZ2Fj/S6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=d/V9YwsR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5D8260B36;
	Wed, 23 Dec 2026 14:10:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ihlm7ugehXV1; Wed, 23 Dec 2026 14:10:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E45AB60B45
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035051;
	b=o0d6tRK/5Wy0MfBIVVKSTym3vvWV+Q2O9oAmim5RQ7VgF4vboGbgTxs7L3FXUWQ3pSGv
	 jHPsD5uIYk83NuOAy//UI23HOcfJa6Fg6/03332SjawRQzD4x+O2yTMq58o0h/ujEt5dk
	 c0c5tCmGHaeVUKZcX3tX062ZD3ucycyg2QuE9gJAP/iq+Jqy/U9QtiJabH09euNkNyDjT
	 Q9GPg/e3YPzyD4GEv8z7kDYEWViN09jNBRccocd7/RIphrr30dwH+qmxwrsaAB2mAEjGT
	 LxCf6Gx/DKHpWs2F6IUBtUeCPqxJiFQKy12HiIdppDgyiS44/jVF7DuAk3Z/2B06z4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035051;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=xj1MfaoJDh06tUPlENdqhS/+0IvGdIwK7tagot0iGu8=;
	b=dWaO0yAViQoWhJtzOQsBrv1G7HoCx5Tb16nX9nETr9Dko7VC5g5M9EcPGuGs9Qk9XsxI
	 xEJThA4MgH8HWKgFSQu3QnyPY81d1gy6rBAPJ6CsruEBA23+vHwilRIX5n0QA5+HhvBTo
	 gbfx7imTVrgfBBMr69I8PXz339F7d73kmpvFoIXtO0T/ad+kYKPOBuJhmsfwtwZ64AIhr
	 c/tKtSpPqB54yisEHcUFu+bWHDUq/bqY4RtQPk+crRbx/VMQxYgWHQ/h0fWV7sD8xToCP
	 bxQpDvSlfBo1Z/GvpRnfBfbOFVMTGB2GzZnPpJ1ng878by/V661s7Beute3rpbSKu5Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035051;
	bh=xj1MfaoJDh06tUPlENdqhS/+0IvGdIwK7tagot0iGu8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qZ2Fj/S6FrSTUsrjLsTpntozKniLBeAM1zf2EQkcYUbsDfUs2q4IdjI6WrZzIdv7a
	 pwzFelLBaFrG/gutdxK1Lff9Y+EtAJXBiJB9wTmW1Y61URehNRya0YMi0QgqzRxM0S
	 90qK5ig4OSxIDk0Sg2CGoa2DBt3nY45BW5cBKePOc+AkDT9ToeusMn3uCim0iUJYA4
	 LJnyv+ZC95v+bFwW1fiqmDsDQWLf0UktTV/P95obHxt+qBiKUcwRy/KLmpBdtiHN9+
	 X2tbpQ3xiPbRivGGZOOzXjhdlllfL/+WPFs0day3ALDVfiv58kvHNppXeTAWyEBHOi
	 mBmtHBRflQ6pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E45AB60B45;
	Wed, 23 Dec 2026 14:10:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DBE00330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CD9EB40B21
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 98YL95aKTS6q for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6E1F640B0A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=d/V9YwsR
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6E1F640B0A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:48 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN3HxWkUIV5J9gN3HxGkd2; Wed, 23 Dec 2026 15:10:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035048; bh=Nk2JMqYTT758eMi8/1wPUvjw8edltg25svC3tXAyPv8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=d/V9YwsRpkTUN94eB+VLtYzef+p9/5+WPv2V0S3SJvflc2R0ibaTNTi0hvW3W7spL
 9wL908Hx4QTeLrKgdNOnVdUGS5+G7j6rgSaKBBUqtmoe2C8SS2KB7FghiI8s2sxK/k
 5E5BRySQop1/0IO7EcRbO8VIw9YpdoIiAk2xia2AVxJlSPXm42wmI3WPgri98RW5w2
 YQplcAy87kXwwQ6aM6F6UkOzNg8RNxDpawF89ZdAcL6WZ/TC2c5OYQm3ziB9pFszj3
 j/ZJFR7igF8uWUcA5opeOW6HcUNFQq/MWoLQQxkEegziH9btN/vW6O5Ltemm9jrvBA
 0udRzjgUaWnpQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,
	Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Wed, 23 Dec 2026 15:10:47 +0100
Message-ID: <20261223141047.3536640-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260906165149.1035063-2-bernd@kuhls.net>
References: <20260906165149.1035063-1-bernd@kuhls.net>
 <20260906165149.1035063-2-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOYo+LrDWyCAwexe7tPCA/ghvz8VUzjkNkXhVNGD0RPcHf2dmFHID2Qf3s3Wd12NPUXPp40mjp5rMA28J9oLZorb5iRU7TIJ8H8+wQ3hhue+/xJlAayd
 1UUrjAUJHAVVsbTicD7Yrj1hMck4rciyBmsiox+Zid71UzlRjpCCsUlE0nJ3jhTV8Aq82R9M6be7b4yT45ql0o1dTSB2z6JGW7I5e0ZMXBVGCkNDy2Hdydju
 a0IN4YIs9pIVV/NZltZOdN4j3MUV3TkoxG3c8ejzvN8/YaO06aBrEmYxrpoIW3Kr
Subject: Re: [Buildroot] [PATCH 2/2] package/boinc: bump version to 8.2.15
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

> +BOINC_VERSION = $(BOINC_VERSION_MAJOR).15

With 1/2 applied, I checked the 8.2.15 archive against the new SHA-256
and ran boinc-patch successfully. The GCC 7 dependency and its menu
comment agree. I did not compile BOINC with the minimum compiler.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
