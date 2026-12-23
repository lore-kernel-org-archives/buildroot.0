Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A5D606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CwLduRTg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eetmGahA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF08540C8D;
	Wed, 23 Dec 2026 22:59:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q0IWDgIJPyoR; Wed, 23 Dec 2026 22:59:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9649040C89
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066772;
	b=ZV7p30ByC7Uk36lo5VHB4R+ghKIwdGeST9eBlB94q+J9rE0csI7F/e+EqEapTLTTun1V
	 Q/cjU+DavvsC9aUmBKk4AKVdJlfr1abnhUs+7i9rpyLRwBO7NYjHYs2zzDyOGkO/miez+
	 r5wAvM5WcTRD64Znm8FZ5RtOXQNZFYxwsHg79YSnxF4nrRoEeVm+/lOtpoGT2ub6c3GDv
	 Kw5bf/IZpIRB0PtjfHcpPKnqQ9oFjM0ZIcc2FceYo1/Jpcw3O3w51Vb/ShOG3/D3XW9Aa
	 AFiELims/uoDEh4xG/7ZJNLSGMEgPGEGKkhigwwn0MT9RAsRLJLzw8jLRKQ4ctDdOgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=G3jlcIfK+t+e1Hhn0vsajcvC/YSnE7OO0ZU2gzVAutQ=;
	b=rKWSvKXcXs40R6bXJKgnX/giW/sWc85L4vrG17MdnQfk8BMlvEqBGrSwbj19LG6xywbx
	 5pVdbxK04msV0yVcsxQV2QNgkwCHRnhXffd5bqIVt8Bytkwm71P9ETS7clU4XRo8VBE6l
	 zQ19oDbOr7mQT4RWNxcHVpYG0+KJhHklvYbPgAG+GtWxe0H392tpUv/OoUXyeYDYaL9FX
	 MR8l6YjbX5ciniaFAT83m1vrc009E8v90zYA03oDUNiJy7d/tT35pkTwk0Z8xvw47jRzE
	 Jn3twC/CYDgFRiFFm9eDdlV0nq1uFCc6SC6Zuyb7w7NlI6duMRqk0p5dtbLZJLs9dpg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066772;
	bh=G3jlcIfK+t+e1Hhn0vsajcvC/YSnE7OO0ZU2gzVAutQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CwLduRTglEECqyfTdBXIx7bcZ6ergE7wflFcR6guICQZPgeNy6fphP/M+EN4HbCkQ
	 ty/YV/P/Qn1HDWaFSINaEl5N0FTkMZVDwKlakuz5PyXkv5avVmKgpkhzZIV2Ppf2H6
	 t0tdL9ZsYCAL5ycGQrMPW3X/JzB+aMHKZAfR+PN1IqpYL+Sw5+iOZWbuYOnJ6YqUgl
	 jf4+X4NlgTgu+i6+MaQxQ8QUoPoFqETUmirwY9Q4H4OD47xnH8u1oGgXoQ5TSVLVg5
	 fLVuckSaybjVPTTmId4yYUVGquVmStAu6S3MrI7bKVXe3zCmpwfkmY3PVjTjqyejp2
	 FE2JqLQAcbc2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9649040C89;
	Wed, 23 Dec 2026 22:59:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DCA222A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D9E5E606FD
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2gGzQ04Gh820 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 05323606A9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eetmGahA
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 05323606A9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:27 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIsxSi6gFSE1gVItxPwpn; Wed, 23 Dec 2026 23:59:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066767; bh=OF2ewp96E7WZiiRNNu95xgDLLwVMk3Kl2T9KgUGADeI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=eetmGahA4ihuZrqK4yUBLcDZctTf5aJvoCagyRy2tre/V6ss0xvUaCNttuhaRi1UJ
 dduMI04TZ19dLOn5nVm4SQMqvgqyMQ5Z5xC0HEn3E+iDy6T4QNaj0DxcC23SWbVrJl
 t5i7VHeZJeP9wQjTNPrWlONOS6jiY7OFkPp424h4y8w2Qf1Sdj3Pm1TjIhkeqqJ5sn
 qViVMPblK4NA+gei/+ovmRY85tf3tUvF1bc/XZLCvUSEo5IlNogcl0mCafQ4S/7HSV
 cSKWUfsVUa7sUKslLAHol2+vCQmmqovkaV+tyVaUlQ/mKunq8nEv7rUERKUL9iHebv
 FYfMuR6yirSmg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: konstantin.menyaev@gmail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20250604132449.1385328-1-konstantin.menyaev@gmail.com>
References: <20250604132449.1385328-1-konstantin.menyaev@gmail.com>
Message-ID: <179806676761.962175.8386671355917120761@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMpPuKuGKYcT9fDK5Iiwtk/535PtU9b2JqY5j5WgpqTHnSDGyxC2sTylHQBHswQuHSFxWwBfs6aVN4nb1cFuekneYAWflmxBVV3s/hajWRIq/Va4mW38
 Gzpsx65EQ+ZZF8V7ScjeDcrP2eFFqHsh3hGPyaE4mNGSewtF5+4aQhz6h3qZyEp1GAxTcvMZjTUbaDXWX8fB6WHbIwmGZR911n8iE2JxlZ2+ySu8pFQ9eSHr
 PjiDZ7gaae6ZIu1uECst+2hpRtQvBb78x/J8VXwm+0DfgKXz7UKR9yvgSUSoRCj+
Subject: Re: [Buildroot] [PATCH 1/1] package/mtd: build package with fPIC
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

Hi Konstantin,

> +MTD_CFLAGS = $(TARGET_CFLAGS) -fPIC

I built mtd-utils 2.3.1 with the Bootlin ARMv7 glibc toolchain. I then
linked libmtd.a and libubi.a together with -shared and --whole-archive.
The link completed without relocation errors and readelf confirmed an
ARM shared object.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
