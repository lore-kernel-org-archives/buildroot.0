Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2411D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bu9pykIc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OCWIKZn1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0292380D48;
	Sat, 26 Dec 2026 14:04:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8_39ar7hjcDd; Sat, 26 Dec 2026 14:04:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2CE7480CFE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293875;
	b=SvBiHfeEagO6jlZSJ34B9XYcs2EgKDw3Xyy80irscr7lXxISS/yCenWtLR7s2eFtLUYv
	 qZOMz7Mm2a/g0zEAlV6MxDCzJKy4NwQJvCsIts5ji/epLcj2+v2diD/9Om06u/KeYh26s
	 X+cQ3/PC4OmxmQN0KlPOX6G6ue7VYko2RQ9BhHbs8/3E8C692YuXbiAEH3oHHi7YhrqN4
	 hw2Th1hfOWMypp/k/hNTapFtZucGYwf3ex+x/XldJBXFPCYfff4HrRkTJkQ6x6zUl9H7J
	 czNxfnpML4HGuE7LkubwXPlNj3HxYMUHL5uQlu6J/yyFBqGT5/2b1m0QjOLNjUaUvFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293875;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PcKEDazksZIzjgOz1eaMQMzm/EvGratv7xrT5abN04Y=;
	b=HdWcH1eTNUpMC9INgy+DyuIKdkA82S6wmw42TcB9e0jXYvUD5ZpkzrKWkXkMunr3e/tl
	 YdoOhFtyzPfWHA0zepwcBjFn1WYPxzGe3oKhttw5ljJRSrJrI0o8l22FNKFVWmsLMC76D
	 IAT9ySuWw2lTaGbtE8Ipk2OqKbnHoO5MB72dTvgmHDAcndrnkDHhK50ZP1WGovRMYFJWn
	 +h3naRgXQDMJ4itg2b02SM7La2d98H7ImpTIp1oCf7FDyUswE5GlU2lcoPci8yUUYjEEw
	 oEhS8ivKr2g5jhZxIPYWaUfLlzkD4KhcHEmWd+OTwiVnfZ9id0nX+vGheQoLlXmSA1w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293875;
	bh=PcKEDazksZIzjgOz1eaMQMzm/EvGratv7xrT5abN04Y=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bu9pykIcKFbMcFe/mw9/yioDCb2LDsU0KurwyGuPdogaOjqarkCXHcTJV/ERD9cvC
	 toSqMFO2Pr+BDBipcDWlOwSlQpVAgBGuqDcrjJGuiNSAoBhRv1qkr0A4uUOIJVyOGK
	 DYw3dRwFUJ9SlKGtJY+0wiEi2UaCi2JShCBjYlu7aDkwusVzGrfvIn74QmaHSz+Xun
	 EOQGjcCIP7MwG+4kB5m1Mz2wyRjT85Bk0veai8f6CgHckUdfhWGhxDuxUs4Q/Wh8jC
	 Z03O6behTPYckjj77NdTi53XRzMhmge3RYxKajZ+mILc40s8PP1yQGB+VA2FkhPZNl
	 ribFFZ7fjKdsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CE7480CFE;
	Sat, 26 Dec 2026 14:04:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 30593D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 163AF60602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hvsYRBSGM1RP for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C727A60606
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OCWIKZn1
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C727A60606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:31 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSNpx7VrWct6mhSNpxIJ8b; Sat, 26 Dec 2026 15:04:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293870; bh=cOw+YxvKiEO69SmSGuueR6reksrkZpp2c7SJ2DoghP0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OCWIKZn1jBcvV2PE8huztRdX0usR3YPsoT9zovbjlsRJb7aNi5aHmdwFqj1mhzkcG
 ohP/N+o+c/LtVLiVa+l6T5DynObnFLiQ3gBljqhHz27v6POMwRXhwuFMWCa8GdmfQv
 imt69RGQ0t43/Vw+QzjgWplrs0ybbdvv8qqwTCMeOQzDngEtfSDTavJP9lBo2F8MpD
 ARRqTcR0xiJd3DicNlUwQVMhltu/tNqBXWaNw/y43Gb+rmUfSckRCNTcC0/xdfG1jf
 qBP6TYQoWitGNAseeFBRQaP/XxoSA6Mh9tX5JocVsXlIV9rh65Z2LYpuuI8utWL7lW
 U6nWSHudkjaZw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org
In-Reply-To: <20261106163259.832314-1-thomas.perale@mind.be>
References: <20261106163259.832314-1-thomas.perale@mind.be>
Message-ID: <179829386991.2885404.10955782284868717508@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPmfMwbCdazj5daGtBRcZzDYmZRH4UUdfiwh8jhcGo3FCgRIdCaoEsRKaFh8iTGiwtY2ZUvGp8/S53rUeMNETztvTC9A4Qf4iZfBiwTk6XajvSOGzVuR
 eGq1dpxxNxOlKatH6ms1nGGOmB1Sx1YjtjSZ4UBgCrtI6iL4+O/SRgZCjMHuE+MXbNQjt81pnY7WDcRwF4quFt8Hc8f8IpGc4EL4NRmmWayZNt8k0J9ykxJw
 AgzkS307l1AbKdzrdCzGcU7MSoy1E9e592cPa3ZOWBo=
Subject: Re: [Buildroot] [PATCH 1/1] package/resiprocate: fix build without
 sox on the host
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +	-DBUILD_MEDIA=OFF \

I reproduced the missing sox error in media/samples with 1.14.0.
With BUILD_RECON=OFF and BUILD_MEDIA=ON it still runs wav_to_header.
Changing only BUILD_MEDIA to OFF lets configure finish.

I had to cache HAVE_CLOCK_GETTIME_MONOTONIC=1 in both runs to get
past the earlier CMake crash covered by
https://patchwork.buildroot.org/patch/4600/

I also tried the extra TRYRUN_OUTPUT setting from that patch
together with BUILD_MEDIA=OFF. Configure completed.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
