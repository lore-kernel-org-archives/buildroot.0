Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9F3606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 13:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LKDoOiZL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qDwAXMFN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1CB4F60745;
	Mon, 30 Nov 2026 13:57:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tkMWWvSgExTE; Mon, 30 Nov 2026 13:57:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4AF2D60741
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796047044;
	b=lW0LpKYrX53o18HPIsuqdu4yxkPIcV1QBeMEK9GufYzzLKbu4MLJX3BGt3AOfqLjGFQV
	 qTBMunz168RpGhF1IL0RatvYtV2f1kroQqOfRSUVHgJsHU4wNujnzUcwYtuTK0jaQGsBj
	 Dqfkeop9JR6nfs3N/KYCjFMCS5VxSDZtzFkWSUdosb7GLzlFc7Darn0iCEFXqNDzLW3jx
	 2Xd9JjN8e5bjeJdTiUGOS7GRsixy2o19xfilFtHdMQy07sFCsrajQS6FGFmZBnXu9NRnm
	 2+gaVefhh56v/LmIRsXPMjv0kx5I8b3q+of0+DFsbM6PAV8ZpvKAEpc5E2lSNuupasQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796047044;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=su323OkHKyo2zEVRuZA115HSVwzsYuZefNVK7hsdZbE=;
	b=W3vGsRu8nTPVTos9EwhJplRbF/DWjg64gcKtcUVw91bWBP3YY6ogC2ovnQ4FaSxcC42h
	 QqMHJTuoX+5oDO2B8ZaXXd+QBI0UtNBHXPPJATZyRqUXKgRhFyxiKkGBHYImxcfs9qPgR
	 J+yBMjOcxwk8ZKXNmZdL2MI3QNzwyPwby/+zjMwOS3pm0wi0mUifxnGC6akG+hZaPLG5U
	 xyFKyElUOeFo88Kf0KbNp+bBksVAnw6E3nB8PG/my6lWffm8LsUF5X1NxhWTmse/9lec1
	 UVNpY4ydhDyVU+YQwOsnck8CP2RgcEJN9pA/k5+qqaDW0K5qumeCAlHowKpxFmc7Flw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796047044;
	bh=su323OkHKyo2zEVRuZA115HSVwzsYuZefNVK7hsdZbE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=LKDoOiZLIUtfDkIgUimsVgrWKfcmLNMuWIAKlhEj4l0TjXWo50a5XRrqa+gfQiu9Y
	 VpGdOR74wjwnrEtG8eqGRxkrAu/qCWUZa9/tmlQRZiKD5cZcNpNuAVJqXiXXx+9sMP
	 sqiyvFWM+o9heHeLnVn+KcoPTTj2LyqK1ZVLcnmXczND+g27eowks+1iQ2SM+i8SKI
	 6b4a25X234NVSq18F+flOKbRm6ZZ/Ruxg8QCypzAscCA/OC7UodUd99js9J3gYLhQz
	 B9JKF4ZtBsmxd5xgla66fAdH8zFMMQ3CQXMtrXRp7ZLY3zmTbYZULvNupyQsv54Vig
	 ge44GxXn6NyxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4AF2D60741;
	Mon, 30 Nov 2026 13:57:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F9E0D1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 13:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 080B74067A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 13:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id viY1HV3wa7fY for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 13:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DE5A14063E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qDwAXMFN
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DE5A14063E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 13:57:21 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c4d427836e9so1371416666b.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 05:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796047039; x=1796651839; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Aq11oNrI9qE4awaoqSWuOh/rHFYI2ssKptCwKebfWe4=;
 b=qDwAXMFNtS5W+R+d4Jg5KYpR+k0KaAPyikERdccZH2mcZGlh02GhP8WCy54DPH5YqU
 gW+PLHlngH+P+1sYFS9NTiyvv4ROH+WSOFi8ZJPRGhkuRzwT8fJRraijiij2tpuuZ5VH
 wRzRthl7Y2hKf6SC0DMgu3V9QgvIKzibiA9VWKsvRlP6g33TENMW4uOkdfgPpE8ruHzn
 xikDLNsl1CtRGgHP55joYBMeQiN8ao1SZHNT3k+oEalzUSqfGhmtWv2r2uWCm08ZTzKF
 zAu1FWgZeOq7ohZrr18CcVriO+r4ydfi1rpKHDq4wX5zgQqyMtGVzYbGXVaP1H/zhxek
 Og8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047039; x=1796651839;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Aq11oNrI9qE4awaoqSWuOh/rHFYI2ssKptCwKebfWe4=;
 b=iaaU7XTmTP0M3awZM7JBkd0wPUWTzWugxdiRtDRaH43WuT9jw2xyoG8p6QPuQzfAoy
 GbeIM9HjxwNzgtqSgTtWLEkLUF1P2Jqvfq4SSfsfsLWZRssS7E6eRxGrlREU5ZRIZJy1
 Fk4lrJiLvx8JJgfn/VT44iHRmsUkvM9jACDm6mi7q/zmkDKaRovHSV9Ozh1uTgsxpq0R
 W0e4FYyuuTs8vfBF0UroqIxNh7iu0SIZzfhrbWolgy6bF4eZXBEil9bErQ5/RQGT3/Uz
 RC3Fu4/+ENtJkbncqSfhbM5Nd+yTqmOVgm8U8D3eUOshrz4nTHy5GL5W8IUmPNYxPwcA
 Cg6w==
X-Forwarded-Encrypted: i=1;
 AL+hErE+//echAk5WwHczU43vKa4OrNaKfQeaPZdc7z3bUcvpbhFxdnMpMo3yb9cHpQHrj3dr9mdYg8CwYY=@buildroot.org
X-Gm-Message-State: APuU4Z9MJcRru438yowbsxJbBSndE+/F53AA/0VMNKzJWfcDaQ3yEuNs
 uuYm3cMQ8L+6jFnS+C3mqMihTbb1E3yMtbp8MqCSwkvcLMoPGOPWM5Ne
X-Gm-Gg: AZFdTZfnK3ayavKj8gP+azE14y9XPYX9wbODgjI3EtBTMuDqJiVWvFLoXgDXpG1dllu
 bP6Z3Izag2avX3kkiiCXK4W1NPvl2G+FEuHpSkEcGdR6kCiA+1G8L8zD7vgm/rlpFbGsbCryYqi
 P4/1A9KcnckuYZdT2ihVvdtxChkWU3gzfcihqG5aO15hkNIy8y8FsfDxA6dJEaMpSDcdYPIvt4P
 Zf05y6BQhe6UPupNBsHkMpsMmD1Lg1euRuXSz5t05Ue0J7UJp/oE7poK3zjA2WpfpzfvJgd3KW2
 YYeevFpKS+0tApcqxpzXdI2mT9sbt4xGcS5fxhiw2dhR6eCDIq0pExJiJfvOjTQ5bUlax9iwSkM
 8ICCvLGn+2oUZ2CyJnxgTvwBnevkwVabMGOu5q9rSphue4/cqr8HXnsWh6OnoqeKA7jKJLvtwh6
 eQFIgjk0+V+kx1bd9SYLrrfxEoWEuPdVlqDbD9S+skM21p3mXT5aHRBnl/wUvStr0w8qVz1+s75
 pRrqooLcHguWp9BQ5wxBmTxpASLIdE/9eI9z12UjwdQ5OjPHLJsUk9Ef3QpCgA58L7q0obOkLXo
 +eucLDTKK3eVCoD/CC/EyJKZ9IWUd6X0798GjBOT4zpmKddq4TKySqCNX1fPgEhxZMVnEwKPSfs
 CDcEE/iRl
X-Received: by 2002:a17:907:5c8:b0:c52:16ce:c353 with SMTP id
 a640c23a62f3a-c5216cec455mr154556066b.18.1796047039326; 
 Mon, 30 Nov 2026 05:57:19 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc42easm1153011866b.60.2026.11.30.05.57.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:57:18 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: Bernd Kuhls <bernd@kuhls.net>
Date: Mon, 30 Nov 2026 14:57:18 +0100
Message-Id: <20261130135718.374283-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127190032.1405754-1-bernd@kuhls.net>
References: <20261127190032.1405754-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2 1/1] package/dovecot: fix build with
 LibreSSL
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

On Fri, Nov 27, 2026 at 8:00 PM Bernd Kuhls <bernd@kuhls.net> wrote:
>
> Buildroot commit 894cbeddafddf9322411fcb5257861c1d0df3ea7 bumped the
> package from 2.3.21.1 to 2.4.5. This bump includes upstream commit
> https://github.com/dovecot/core/commit/0fa4382844bccb599b651aeb36fed6dfe1870568
> first released in version 2.4.0 that causes build errors with LibreSSL:

(Review and testing done with Claude's help, checked by me.)

The patch applies to the 2.4.5 tarball without offsets and matches the
upstream commit, except for the test_sign_verify_x962_ed25519 context
line, which 2.4.5 doesn't have yet.

Built dovecot with LibreSSL using test-pkg on the bootlin-armv5-uclibc,
bootlin-armv7-glibc, bootlin-x86-64-musl and bootlin-aarch64-glibc-old
toolchains: all build fine, including test-crypto.

Tested-by: Yegor Yefremov <yegorslists@googlemail.com>

Minor: the Fixes: trailer could carry the subject, i.e.
Fixes: 894cbeddafddf9322411fcb5257861c1d0df3ea7 ("package/dovecot{-pigeonhole}: security bump version to 2.4.5")

Best regards,
Yegor
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
