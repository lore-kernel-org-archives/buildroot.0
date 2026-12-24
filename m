Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6B8606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k52bugt4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C4E5811DD;
	Thu, 24 Dec 2026 10:58:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6s12Y1jCZ1Or; Thu, 24 Dec 2026 10:58:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 53A5981182
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109926;
	b=X3CRVm0CgCQQugZHlGfBxNR7LLWzB7qeT46S99WgJOsTQzB82B7YIaLvWngTk4OlCb1e
	 D7QGP2Q5N8hr496al1rr/COTK5k4JvUsK+bBjq0QCsfXQqZ0rJtHaxLZZw4L2Jk8sR+Fh
	 sQUcop0K+ivMx/wotlxNIlZ/uVDJEPJ/02fuIb5nubE5B6Ur0Kvh5iVxf+SCKPGVVN5cU
	 tuxBaqKGTzy6BQ+v0PeBhSFWv2c1gRDGvyTJTEoxEN5JTY30NFYqxiFR2GL0pnAIregaQ
	 9egt60OCKKpO7+vH59DQkZRjeSd8NHnHPjA6RWaQrk+C6xHf73NbWl4RjBEHPEnGNTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109926;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=07q7hIQLVdc3DC1PI87TrlS8niwrHktzZU8L2+O2+Pg=;
	b=p3SxWCFqYXYZpCDrU1+SMwj2SvSy1y+lOP1POlRPZ+PSjRZqf113VKXBdUynZpScU9es
	 WARSlpPLi4Iyf/C0EOLmm+yFAHQDS27TaxtnExyA60kOBB3y/R/yvKSQ23C8umif3dPmT
	 JCLuot3SvlRblVMKWbLJ4vq9sH3OqqmSPZnB9Cq9pB04GWeBpdFFUfxB3VtVNrMv4UiYM
	 4PD2+BLGTfSOtRVtmp7IN2SsUERIs102Vc0HWg2o7eRUNnlDAQ9kWW2tW1dkWQ+QgkuP8
	 gqBvlLmKbUEEd3GlXr5r4NgS9CX3M8jrADlk06QZsl5fESm2RhrJVMuHT9Px9OopwpQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109926;
	bh=07q7hIQLVdc3DC1PI87TrlS8niwrHktzZU8L2+O2+Pg=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=k52bugt4GiYgOCHCHJv+wX+2ncM84lmwUBcGUD02QcQIoarEbLKgXGoxk9AoMda/Q
	 G3MK+4z8mmBBUtBza2YedpegcGPxZoFzUWFsHGs1I+ox3lY1LEtL3HmC2+g+9Idbd+
	 bSFUevs4Iz3zcV2p+JgctfJNMR9BSq4W5DG7Y5fhVFocjVe+tkByCdFz95bKsc01F8
	 vrFfyGxRvAfaRrHocwh0tdEK6lPQQRpNiDyR/1E6wzvy5SuQO68GEMf36j/4kAKwIJ
	 WKOo2vChGj/q2jBKM4fwA7pt5vXq9k8/CxhfmQiQ5ePUqmcawh+RusI4Nh4c98aro9
	 VBGydHEOBjviQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 53A5981182;
	Thu, 24 Dec 2026 10:58:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C60ABD3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AC3C18115D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aPXOrjICkM6B for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9B557810ED
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9B557810ED
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:42 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so16474165e9.3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109920; x=1798714720;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=X3BFRt2qtofkOvyWnixDo0KKNfRHFokKpaalmlopnYI=;
 b=tukUyau+nMJMWSBFP5bsGOj+9UOI7olNZqqKoLDS6FSimRwBPvyGqbNl8XSBCqCwJ0
 p6i9xFlTW5U2qcqvEb8WSiziBgAocr86Ykh/95CjzxVxUHfLJ+0QmKuNRoY9N4LRsnPh
 SKkzUCQBPMtRNpK5Ybm+53i/Pk8pC8NlCp2F7gwmkSGTivUng5MrkPiPcOo/CcwRqVMM
 eTxZ2DrAnRHMvCkI/ZdVWrBZb6bmpktQop+aNZqcPK0wmT6fIudsHP01DU9HoG2CXcr2
 nVI7Y2bq1OlVx4E7QCOckwatsO6Z8lXffoje5wHuPiw/NcG3iGRnrycFOrMxehzW/vzw
 h+Kw==
X-Gm-Message-State: AB4q+uFftA/HAX1tEP0SnJ1kqhSTduceXNZm4SmBfhm+BccWQBBnBXpp
 mjqhnXIx+zA8MU2wzEph8uZvmzQ1Yznq1VrA6BQ8Jf8zp7e18D+lWQ2yKtz/62Qkn9zefjV+QKb
 NqwEgmYk=
X-Gm-Gg: AZFdTZfwG8YQFJaESSBEb6+YhqMEraR2AohUcRMFxGHxe6bwb8vCNdSBauO7RFwEs6b
 IhlIKFtsuT5mLcU9KV84+UQ2XJ6T85OktiXArUSidlE5aZ2Px71Ky/E3XbzaaQf/3xXPaFbM8Jm
 bePJVeIi6WkKGRnf/tx86+/Nbfm6fkvGKrt2Kkz4+Hg1KA9vyzc/1nsQ6tR57XhRyHMlCWSGl+o
 M0cr2UlrhMhSRNHHyFFRHUriTbYs7IrEcmJR6Gz/fdycJTGyj7Zq/QMaz5DdyONPCeMvsgaoVtQ
 7QkXiLCRENC3hftCFKvWHr1BWCw+h1yr5aTDvkmbT8Ub+YANW5CHHyd2KLsPlvU5oepIUrKU6M5
 wQY9/gjz3CK5W+tl/2kCoa74jqKtV0L1zLkNe41bb1rdMl3gQ4R4WlLxZYk0cavcz6tMqNCLTXe
 ObILBmTs1yl/cd5Hb3wbg+/KWe2R0fmEyLPNJ/VCbbmAOOGwaD7afuQJpwBaT4FVu8IZtrf+NMH
 hRSyumOZgEYpaP/EvMU7Z7kbGfD/NnRIV/dyzXXia7ASWsQxY3WEjKaU9+mydv9iw52AzIULE1Q
 I8tDnOCULc8A7cx5K6r7R5KGzhkxQONJ08x68ZfnM6LP478WuVKE
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id
 5b1f17b1804b1-4bdcf8ecfb2mr135564395e9.33.1798109920578; 
 Thu, 24 Dec 2026 02:58:40 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm421595695e9.14.2026.12.24.02.58.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:40 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:37 +0100
Message-ID: <20261224105839.688382-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215121546.3033960-1-giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/wilc-driver: bump to version
 2026-12-15
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Bump to version 2026-12-15 to fix build failure with Linux 7.1, 7.2 and
> 7.3.
> 
> Fixes:
> https://autobuild.buildroot.org/results/3fa6f79b20053cb7a86094b819918ece9bd92a93
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2026.11.x. Thanks

> ---
>  package/wilc-driver/wilc-driver.hash | 2 +-
>  package/wilc-driver/wilc-driver.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/wilc-driver/wilc-driver.hash b/package/wilc-driver/wilc-driver.hash
> index ff2f282eec..089467ac11 100644
> --- a/package/wilc-driver/wilc-driver.hash
> +++ b/package/wilc-driver/wilc-driver.hash
> @@ -1,3 +1,3 @@
>  # Locally calculated
> -sha256  3baad326c84b212e7ee960e6afc3e0f4c2f4a770a35c0990f040bd9d845ace8a  wilc-driver-2fe5db970acc0c0df1cfd6a49087ee87dfdd01f8.tar.gz
> +sha256  f88e57610ea98ccee651c0d19cf4e222b9bd00da8a8707067f1c727815d8526e  wilc-driver-100206bb76ad8e40f7c46d3ed6e11f5fe1c54cbf.tar.gz
>  sha256  f6b78c087c3ebdf0f3c13415070dd480a3f35d8fc76f3d02180a407c1c812f79  LICENSE
> diff --git a/package/wilc-driver/wilc-driver.mk b/package/wilc-driver/wilc-driver.mk
> index f33cd49f02..99eb01a924 100644
> --- a/package/wilc-driver/wilc-driver.mk
> +++ b/package/wilc-driver/wilc-driver.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -WILC_DRIVER_VERSION = 2fe5db970acc0c0df1cfd6a49087ee87dfdd01f8
> +WILC_DRIVER_VERSION = 100206bb76ad8e40f7c46d3ed6e11f5fe1c54cbf
>  WILC_DRIVER_SITE = $(call github,benetti-engineering,wilc3000-external-module,$(WILC_DRIVER_VERSION))
>  
>  WILC_DRIVER_LICENSE = GPL-2.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
