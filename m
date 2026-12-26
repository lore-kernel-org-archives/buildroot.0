Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B617606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 09:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HWswxOoe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7YV+blp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C7E280CEE;
	Sat, 26 Dec 2026 09:05:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8V1cTRC-GU4W; Sat, 26 Dec 2026 09:05:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 66AC280CB1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798275948;
	b=J9RgXZCCmYS0d1jglobtcjbkZg67TAaQZBP7dKBGX5KF6Meifi3+FDZhoauJByzR5HJe
	 TmLk6l3fxd+hzjtYGvq6unoGAcSNH3iVJ6I4hza0DOjQgnC0aWXNs3aC9RaM2EgOis2XP
	 j3jGTHvnAKk2QxN7uVnlTrV3O1RPFHGouSedF9lH+YHrM+0+esXxKdyN3bxj5o9zl042c
	 WsS3dT/kY30Uc73tq4NnlnQOIMEUmyvzDzXZOjhF424PWGiKH9IMrWDQTueb3l3p9Kgky
	 uXPwacRnpx8APN9v/mOGSOVEuEZtmzFbJRaJTvMQ1YF7O7hQcRucZzeOwGuTENQbknA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798275948;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ZMTXSaEoQ4ycX1gh2I33DRDCJEaUgX3SVHGkWBMeMF8=;
	b=S8iRSI+pOT6mOBOMKMv25pt2ibzNn5Qt0t/QK5lDmnGrR2tddxJ7Jua3wbGH19XPAIhr
	 sDgeJqL/6mhBHuz3U1i8MZIDl1NFyVnXDVZJ+kI54fBqLt9WK3k+MSID+wivT5/x5DdPJ
	 JPXPooLRV94HRJ0OwODoBhyglvkaqgmiEBFZw6xuvyLjGwhJ/FRES7L2Nhif9i8R8WId0
	 f862p98vXFsbVJ9S2eg+um1fWqd2XCyp1M82Qmb+SM/rwICUO6B+PiFdIcwtLR3lyINWd
	 P4O3IdUofQrqkiZxlIuMIWIP5ccXQ7KbGFPv5aHkXubt2JAkm7GG5gDgYeZ5PKD2BkQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798275948;
	bh=ZMTXSaEoQ4ycX1gh2I33DRDCJEaUgX3SVHGkWBMeMF8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HWswxOoe17SyETKFQYHpAnt5NTc6bnU2RwRbbtLV8VKzby0/gVrWkUXp75yvoBEnC
	 IuC1BAcfUJFOTLUbbNLCK7YYtW73DdsSfyx+LA+ljcQYT1pP2OejpKJVNKF0uWanc/
	 REkqCWHJit6RwNzBk70Pi7Sss5xbStGLVVl5N8RPWGaeMDzK4ZOMyyY+bQqi2dtAGj
	 PBh3ZLB0i71YXQ9xW+MAXBF6e9RTADWMe3eibO45/jb8CjDW5te3ou4C/3Y0vMuLgC
	 bYPpgthI4KGUz8oBy4k6GrEA2syiH+wDRG8TrzUWjtFfA/lj8qneCby6ATAkvT4eE5
	 W3a+6iWq3VuMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 66AC280CB1;
	Sat, 26 Dec 2026 09:05:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D899B22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:05:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CAA2060616
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:05:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id peIjM2u_DtaG for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 09:05:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CE31060601
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=n7YV+blp
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CE31060601
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:05:45 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so35898525e9.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 01:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798275944; x=1798880744; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gFkIUok2qG9sOapUwpZvju2ArG7uP3d/lGJ5FHyDCj8=;
 b=n7YV+blpR/hKFfutAqrRmxeVK3fxWNnpXonhCKFjm+gm8w7+FLssnJempcW2DaSbef
 Ymn4WrJhLq93c8sVX1CLsiPvVKCrnCkFHTSBoWo1VpP+qcn3StV3etUxxVngz5CoViae
 lQ1fO3Z4LP2SZU0YKyA3WBXkxtfPrwinh6H77PrkZU055uwhAe8kunlK9q9dFmOnSn+0
 7fMAsE1Y3sG5wbGUUhVD2GNBGvPfJ3QlsiiTIGEkMTD1XXgbPnBZRT7rGK0KhvRcieSf
 nl+oCQcw7XHUzF/oXIKnk5BBfBqwSXZG8fnvSa0/Kx8/yNVQCUqZUZVTwNupVCsPoPVo
 Xo+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798275944; x=1798880744;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gFkIUok2qG9sOapUwpZvju2ArG7uP3d/lGJ5FHyDCj8=;
 b=jiWSsvgN0IR/UO2Fa2mPZ5MFHQJB9B67Cl5qMlNdYqzIYEp63pMmIae+Hf1nf5EK36
 KWI+8hSDs45yiR8gHIOUz8yKNVbw/Shi37b6lugtMw8HwWd9Nl7MVgK0XUygIPfcJy0D
 4gYAe2tQAGgjtXqI2TMF4HlR16Sl+/NbS4b88UXVYXEYCB72/lfH4arUUsCedXInxBpk
 I+OwIOW1I4E92rtj6XeDf96hkh6NpP0N0yYcsA/3bZZfY5bdB1DE8iGO2T+7fg8M+rww
 qCGKJIQF8Qx203yS36MiP9gM386Zb1nYH57HQB+3L9Ws744FTVIqBZJf/oY5VbV7RYKt
 Oy0Q==
X-Gm-Message-State: AB4q+uHDfSLPPna1XNYTvpFACIB4k3wZxXLm1ZjzUaof54YfhovWg4KJ
 79jCVK7sY5pAQsgL5MAbQ9E1glmhio1Cs5lgrfKcz7pCpTbxE3QSOs9UX7bwQvNT
X-Gm-Gg: AZFdTZdCocAr9/A7NNFaGwAq4K7MaXSkiYIyjRBCfh0vTes+Lpx8j6xAYr9UVtwNEBn
 uWK26/zhGW+W7eX7SzMRsU0lQlXb1S0hgW7IBgsQhEgFNQQ+Y1AwA1ZBoARl2Paxv68AD/00XxL
 YDvuSORhjNkecJdxm1VfXEAwBi/Wl56ytfpR577mVmCzTZg4xFC93xcCvBHsGm5/3S6Q/mxIkYu
 9vfrW5DwKHlYFnQQMqjZ+AQ1spld3kbgfRD3N2jxlfZ2ydtX4dn9qYRegj87ssSF1EOY+OcGP7P
 NZS0pv2D09hi5dXIBZKy16cnBU2ApU/ES4TN41nAtkf92V8LTalNc7XCz3L+ui+gZ/UgVLAyWFL
 cNO7qovZSaS8vxYSeTnoDzWi98HWBDxMZSaMZ+eb4QoRWwTmSdi47zLpMb8sTuwqh0PYvKJ41qy
 XHcGZRe8FUQSHE9gCgap0gIQooCMsaGcCFJYCy1MrUtF5Yk6zNV4Xse4+DEAv3lb5QLyJmg4mhL
 98HVpNXyZFNmSbVWkrhXVVizl3m7K/JADlY9IL0x3w1O5JGrKs9kV0RxGwjRztSGy9fIhtsCr+u
 GnbuXvSY3lxoqBhNqe2I93Dxuo5yRwJwMr1+2XF8amZMjn6WACH7duqg89j3qaU3ly8LXXW1
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id
 5b1f17b1804b1-4bdcf8aa30bmr217752425e9.15.1798275943451; 
 Sat, 26 Dec 2026 01:05:43 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2bab3baesm122933115e9.9.2026.12.26.01.05.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 01:05:42 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Jean-Paul Etienne <fractalclone@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Sat, 26 Dec 2026 10:05:41 +0100
Message-ID: <20261226090541.861416-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208-rock-pi-4b-v5-1-d7b535efcf14@gmail.com>
References: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
 <20261208-rock-pi-4b-v5-1-d7b535efcf14@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v5 1/3] package/rockchip-rkdeveloptool: new
 host package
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/26 20:34, Jean-Paul Etienne wrote:
> rkdeveloptool is an open-source command-line tool
> used to communicate with Rockchip devices over USB
> for flashing firmware, reading and writing flash storage
> and debugging.
>
> Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>

Reviewed-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Thomas: my patch f50e325e2b ("package/rockchip-rkdeveloptool: fix
RV1106 packing") depends on this one. I only said it in the cover
letter, not in the patch itself. As this one is not applied yet,
package/rockchip-rkdeveloptool/ in master has only my three patches, no
.mk and no Config.in.host. This patch applies on master as is and adds
the missing files.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
