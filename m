Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2333E606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 09:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oDA2f2Ca;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=uYIm+19e
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E91C460787;
	Thu, 10 Dec 2026 09:55:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m22eqbGyS53y; Thu, 10 Dec 2026 09:55:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1003760809
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796896529;
	b=YvqtyPE4yBUX1m+wnP6O6eiKEHVNyHkrTYXiGsEJ33rYu9hUEu8pVz8+UIQp9fwqkpGf
	 gcTpznbOmEuNxaE0OjYNEHQxVlvoCHjNvyZyUY7Tbro0vSoONhqfQ0J3sydTM4ITUmB5k
	 qzKNeTZD8TVlOnX40CdauApPNhjF4k0fo1LzuSBA2I/FXVQxyf8Labc6RitWBcpMFfynq
	 Je28/OXcLEfg+YB6Bhe8LxU9VzrgYF9NeH1RGR1fWPqcewuMRY/6nLDgA1/VpqPyPESpV
	 Z1+VUNq1UqzdgrQHyhB7sFeoMEHz6Z7uSYgAS+W9wkyITGrtSXTBaAq9qX/2eR6/tmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796896529;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=vr34ZPMbLmAGdZ2rQWjbfKY+QUFIeWuDKnOEyzZ+IOA=;
	b=Q66HjTJxP0+NJ1IKMTW+HXXLOUEVlP7aiyYSdkRRNjWQs4JS/0nII9TYHaNssK7pyUv7
	 QuibNfbSDKqf6Fh14NpDuN5M8tMCim+9i6CkJlKxgio6I7rcUnovnVnnCLEmtjp/7jRWC
	 ndniAI5g9/eu+ovxuYCorRajX5VBBwkLwmEV230WCVtcZsqph98yQjZ6WhjHHLGWUXP4C
	 gxrqQJgXHWY2MjWervF+CHFY6AwEyU5S1FeZ+j/b9XaBrxOlULg59pLDqCcy1VCKZUwfh
	 mkwju+/Eda0rJLpQWlBej4dd8CXasOHGaSwbL7uFKionEycURrlMwpwcG23ULzyzSpA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796896529;
	bh=vr34ZPMbLmAGdZ2rQWjbfKY+QUFIeWuDKnOEyzZ+IOA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=oDA2f2Caq1FGmsxSBlQ8i/Hu6WE3K1E83FOh0kDkvJi0ZB0j+ByPvZXbM626lBgTO
	 4sXZ2akOU1RnJFKySN0D63cjJfeJ4ACIMk9b2RDCyvCyZ56wgPfZDQBrQNFwZWlP2U
	 9SnTQdfHinit+VGlkzaipWE1sTCQTStcZrjMIbfssoWH9r52T/nT+mXY4jeZ5owfp1
	 d8WUdzcjWZAluv5B3nBGH3zsYxg0YerYe5jDo5UP//PNIbmA4MBKprrftV8KGnDYw8
	 GuHjxVPlH7XPMXzJ9TX2Klc3ZujCcQ+vZhjtHrfQlFYRO+s3kniY5NKmk7XM66qlud
	 QN7QoNVi58BSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1003760809;
	Thu, 10 Dec 2026 09:55:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 57D5E111
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:55:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 48BBD40B02
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:55:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id doI220aHzJMV for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 09:55:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1893140AF0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uYIm+19e
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1893140AF0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:55:26 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so270983866b.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 01:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796896525; x=1797501325; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ceu2TkkMtOnI0udQvaEtV9kLclA11MYsHdg2B8VrlYg=;
 b=uYIm+19eA0PfXPNyyTVl1nFT2tcp7e+yYJyq72myZp8i0OYdm5dWWbMmKvHUvu+aXD
 vbb5RnaEudnROPoFLc2y7g4qft7zhaQOtZoI+gBMlDdy3JI4G9gLkDX665fjr+hISSYU
 M3nZYtqkjzkWsHfmJbFANd+wYEQYLCy31M72oW+Rru7OUf2YSULMRkzIgI6A3BdOedjG
 PjEBN2i4d1Z8euz4R9ZMW6psDwIDutmu0tIUhDYHKxUsnSxpeOWcG/SPa5+YiYQBm31L
 I3b4a5ccFNimhLlhiW/oQsg6WlSZUN3IuvnoSnz/zZcPb6pKWE8cWH/iwqxV4eVv6zEj
 c1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796896525; x=1797501325;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ceu2TkkMtOnI0udQvaEtV9kLclA11MYsHdg2B8VrlYg=;
 b=q42KhJz37sqYo4U9AIH+FfPoOSIKJ6gBjIITz1BTsqMR3d2K2ehsFnWcYG5JJ/5jB/
 07COOGDF2xNC+smENsV8NtLRCYLoKQqgBj0oJxWjm6kmfymx7N0uqt5vNh8pAfdD2qRS
 GWk2E/lMZyvH6TD893mujSU5viC+V1WcmUYMy9NiZ85cuwOnHpK0n08ZL/tlhwCImIki
 bUFzgBGRKkze2vNG+WNXXgq5EFXBmqZYgTIoIxeKitHzlvufgzx3nc5XRPqhTrQbMa1o
 8pLBUXOxxNQZLxW3vT/VfDaMPECvqDvLyP6UlIPWL/UPpZ/i4yC2OAqYJSL5w0VH61ep
 P/2Q==
X-Gm-Message-State: APuU4Z+NCyAuYKLI3bMM18krk00zPrnB2BXihgWHS8TpaMpDdrKAj0pm
 1VaPO8cefVsYedVgPr1LFq+wtke9NHBQHiA9fjEHo9QBhOh/dlEHeXMe
X-Gm-Gg: AZFdTZcafIX8hWZlpw1/Z4SDc5pu9KZxWr8zC66t3b9us1bnr3aeGQGUuG6OwcdcWnq
 XrqSU3zEl4iLQw9wz7iiZdbQR0TZiRN5ttqBtMcLDvT1keRj71i90xrgguGLyxgly3R554aYkWO
 xQywikrmldtyY1QKTDrr0Jdc0mn3YEUUxhIr/WJxa/+0uvEl2FqI5a4iSWy2AsT2sHbB2nPPFz5
 KAPjS1RznZnzgaR8MQHd/PbaQnrZy2SIgtUkuTnVq8NjQnVEMLPMAnoU2dE/N8IugzVnHpvknGx
 Kvqkt8M+grZjPEMlYC5k1CLhcZmsKI58pBzMUi1C4MdyHLdyVuAZEi99ua+SYPFuglz1W60PigE
 NxhylCmOuvph/GcOS67cVGGXKx58oFoPfpC+RF27b5B/15qc+9mbugFm9SAHXxp0KOHcw0CyS+W
 Q4SMADGmn2lww3Pi2R3CJ74X6v7lSiueiE4px6bWByAVq/Kk00gqVz88/oZdeyVtrCIx66zsgZh
 vYFQHSFXa/8XT075SKe/TFQs6FUJknosUhCGCM8CJhsxpWAW7CRA9lLxJeLdwK6K9Hn23AOmaiq
 I7TYuUozZctlQqksOkT6CEVuOwgnAUCT3xIGsiXep+SDoB457A2Oo5gd/ro/sHZYYBRLvvWyQsA
 fuBv4LZNt
X-Received: by 2002:a17:906:1705:b0:c50:5545:b66f with SMTP id
 a640c23a62f3a-c55962c4194mr291390066b.23.1796896524527; 
 Thu, 10 Dec 2026 01:55:24 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597c7d98csm173834566b.72.2026.12.10.01.55.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:55:24 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 10:55:23 +0100
Message-Id: <20261210095523.3141733-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209214247.3306219-1-giulio.benetti@benettiengineering.com>
References: <20261209214247.3306219-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/acl: fix build with musl and kernel
 headers < 6.13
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On Wed, Dec 9, 2026 at 10:42 PM Giulio Benetti
<giulio.benetti@benettiengineering.com> wrote:
>
> struct xattr_args is only defined in <linux/xattr.h> since Linux 6.13,
> but musl already defines __NR_getxattrat and __NR_setxattrat, so the
> build fails with older kernel headers:

Thanks, I reproduced the failure on bootlin-x86-64-musl (headers 5.10)
and the patch fixes it.

Could you add the origin for the LTS maintainers? libmisc/xattrat.c
first appeared in acl 2.4.0, so this has been present since commit
d1111db6fc1b ("package/acl: security bump version to 2.4.0"), affecting
2026.08 and later; 2026.02.x/2026.05.x still have 2.3.2. So:

Fixes: d1111db6fc1b96579d799acba3edc177de9dc7a9 ("package/acl: security bump version to 2.4.0")

Also, the Upstream: tag could point to the archive:
https://lists.nongnu.org/archive/html/acl-devel/2026-12/msg00000.html

FWIW, package/attr got the same fix in ff13903bb4; it uses
__attribute__((aligned(8))) on value and a (uintptr_t) cast. That
doesn't change the layout here, but keeping the two patches identical
might help upstream.

With that:
Tested-by: Yegor Yefremov <yegorslists@googlemail.com>

(Review drafted with help from Claude.)

Regards,
Yegor
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
