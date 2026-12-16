Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D8B606A324
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 16:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F/p1dYOn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qKSJSMON
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3DDA26087E;
	Wed, 16 Dec 2026 16:12:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V8pUmbAMExRi; Wed, 16 Dec 2026 16:12:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E7CE060884
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797437554;
	b=nShEXWHVW61yv9bucK/xWnWdsk6XTVRZ2KfW4Crbxm78qSpIq0tF7j4xJkyne5X4/OAr
	 vWNB1582jmjFmI5wPIRF4gtQJo8io4MVMp06OO0l0GhE2eMfs1kOt1kWPv5y6s/kRmq04
	 uWUFzVxIq3PdU+p1SKa29uJPk2gmdkknJng8DCu8txRL6tHpjV5UBFPE3TpbrdSG19oZC
	 emNduhx5zBafnZK3/3c9ClU67rswW7Wdefl6yLyK8CxOQEBTaQ49k7a4NdELQ875GrIOu
	 CVgCnDlWTPyHXB68MzwAKSrpEF7i/3/XjLFuo7DQgvQ4D0Bl1VDTNjD3fysRqWVmmQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797437554;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+zZXFsz3X61a2/MCVbQCkAZ7I83w5hq/PTjTcEsO+U4=;
	b=pq+2geTLqtizrhgnYS/QPe5lGUDeUhhqn+A0xfoXpw9ObMG/OFVoikXOY57hYLeeBrH+
	 njrb0ry9Ro1Fz1Kzj1M8l2vlkPwCMr7n1/AWgee4VEPOrkmiw9r4f3Dkftj1bdqYktb1v
	 fIx7CyNZ1QKMVvBGM8G1RoDq4mAL+5W8lfKEMaI7/2GgqoDYg4DD5+mDmxr17HbkeKy6Q
	 YMWItpZuMn3t8Oqi0LVWJ5iMHglczbpLbTWpo+Pd/Vsxt/PwOS8IV9atYM5HAWNfUdzTT
	 0cjdQEJMhOqiNNfGeng4ozvpLU6AzyV3P1XGnVPiHcE8B5S/7Be0UWwX4t0S7JaVWUQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797437554;
	bh=+zZXFsz3X61a2/MCVbQCkAZ7I83w5hq/PTjTcEsO+U4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=F/p1dYOnlcOPAMc32pwiAXGMEIBbN6DV7owgaGJfGQdBA8BplqguUMvJQKI39Vs70
	 ZoDf5EtlQFR+XD2rHXQiN7/XuZzDacn6dTrmwZfDk9iHyjyHtDcNePtNUIzAEK4blm
	 vR62k89Zu1xd/SOnRFljiPjEyTmXJNVSN/jX3xHjxMXOWlOwz8h6ULPwlrBQr0ydPb
	 CAvuIH5dFASXm9dE5YIkErAo1oIM8UuRXajp9LnI7+LDHpf65WkuvoQy1wzC6qyTWl
	 2sdaeusx5uBxqsCgqTCKjJG2pZwnUzXD3HDWdPjqey/+6mFxXnKELBR0cuZ8MKG1PL
	 KEA1+n8BU5c0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E7CE060884;
	Wed, 16 Dec 2026 16:12:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F6D31BF
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 16:12:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 60AE381E59
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 16:12:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fdB8P_GZL-dm for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 16:12:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5C33281E57
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qKSJSMON
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5C33281E57
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 16:12:29 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c525b413cceso387404066b.1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 08:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797437548; x=1798042348; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y+SwPvlFSicUSCpL/Ys5OWy0NotmWKBU8NebeTeondI=;
 b=qKSJSMONeDKxQ3d5cbDyjpiZQuF0Bd5oDN/7tfDsCTV8PCHGnKQEJoiGXCZKIq5qdz
 k4pgrr5WvBEmpVTQNdm8s9mJT4mFQ3JIfqK1ZPx8qjc013GI9uyZ5fqTqTblcxEL9JCE
 J+0FskqCE6zXz76MTRxS4bfyXpoYIOlHKwsM3I/uJG3vSFyKuTu4xm4QiqcKvK0PP9Lm
 zw4GNIgBuuOy8BtKjVqUD5KjBtz2j/adbMFqUPsjOLPAyVFSShW/IsseYwRwZHmR7GZz
 uGXZBU3wIQHpKorjWkAoD0Hho2eaGESolhXKpNKhbLEKTZAKqjDJjkyjAb0COd3cIWVh
 0QuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797437548; x=1798042348;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Y+SwPvlFSicUSCpL/Ys5OWy0NotmWKBU8NebeTeondI=;
 b=eBn5/SRGBbGqGEs1yQ6/IN1ocyliq0c56zgd48F02hkl3rgXJb3x2KgulXLd9LnVQ7
 vk5P6oGcyKKDtmoMgKxVXcp0pEhWgCX5QyDmLbhRHJ8RpXE4cAeHDg4Dw9pzmqXr1xu9
 7QNil7H8qBouleRRDM5YEyaqzIKKyGbWmqq0kuc8mnUMOBgr5TQBqLD6CTtFFuj7pMdt
 smNHQ9pKlVsevxBWjCXB82lNZFa4Utz3fqs1ZWgkgHAhuDPkRf2YNx7rrLoBRJkAGclh
 w6Xtrbklc3Iou00pmTwqhFfYtagAfpX3EONPJV6XXdLHYHP2NMB9KqizsYN/1WpuR6Or
 H5Pg==
X-Forwarded-Encrypted: i=1;
 AL+hErFq06zvGBnl9P5p4+8P/tWORy7BME/zaZAap9JH7pUFGdZrgVuRVR4EuO1VTWkESyTJFzfAp7KCgFU=@buildroot.org
X-Gm-Message-State: AB4q+uFeOSA0ggG6f5GoEYTRCOiOQbLG7T3K7ixKCrjIhsKx8LDVKKw/
 YFzBHsuiM+HwCOse/+5x4XuHUb/jcs2dj1JfgWaqLVuUf5CFzG2F6/LSbY3VqQ==
X-Gm-Gg: AZFdTZe/KYDoFJbdteHNj7gGLk/akEZtoCDWwvhOMEL7/xO0ofH5V0ZWPWDT8K2nwXH
 DXf28pd1JhTWDOvs+IP1+dtGo/WAHW48GNkYRj4fb7T75ySPH+nPzEr36urxI2rZpPKtT6Wa6/P
 hQ/2CzbizAsja3teLs+y8wbZQRU4O6NOe96GN/jjYYoh94iOhqc2aCHBFA+iEx1zteKrRdOZdZ/
 8S+awM7oQUYhHcNJfdYFgG+gwk1yizUss+pOPrxzjdR7JLjd0ZZ5Rlgp2+PG4hC2tvvfGMTfLLA
 h75kkTzbofh/s57oggOQnAeyTxWWsIOoJOtfki7xwErnhcvxgSe97qtSgmE+hiEsCpEiG/8QCOK
 Cef+xwWXLS3upPUIt4e7+Njphnt5WUge9bfjEpJHdwxp1NbXhQR80VxIkLhFaRiY0rS4kaN7gMB
 aYMweXlkR4JsTQyymN2l19wvBWFhf9nJayEha2AnKPz3mu69Fsmbt3QWrGxq0ASVbfZ1eR1M5de
 aQnkO2M4iYtCFTDUSQn0KQ4n9OLDsgGO+EoHQ+YRwpwRPQnrKxgaqxDItCYBbyh0X+WTVoJMVVS
 NaaVMoZivRI0gNUJRURha4U0ifYIkCtsa4jZuTcprRiJprLiaZGlbKgTBgMWX2MfUA/i+BBDQLh
 PvdbsGJpRGquSDhexe9Z7YeOSXu66aQ==
X-Received: by 2002:a17:907:86aa:b0:c51:37ec:380f with SMTP id
 a640c23a62f3a-c566e0417a3mr294357166b.0.1797437547722; 
 Wed, 16 Dec 2026 08:12:27 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c567078191fsm95931866b.0.2026.12.16.08.12.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:12:27 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Date: Wed, 16 Dec 2026 17:12:26 +0100
Message-Id: <20261216161226.4019135-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216150803.14432-1-jerrysteve1101@gmail.com>
References: <20261216150803.14432-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3] package/fastfetch: new package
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

Hi Jun,

On Wed, Dec 16, 2026 at 4:08 PM Jun Yan <jerrysteve1101@gmail.com> wrote:
>
> Fastfetch is a neofetch-like tool for displaying system information,
> written in C, making it much faster than neofetch.
>
> Fastfetch detects its optional libraries at build time through
> pkg-config and find_package(), which would make the resulting binary
> depend on the build order. Therefore, each optional library is
> explicitly enabled when the corresponding Buildroot package is
> selected, and explicitly disabled otherwise.
>
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
> ---
> Changes v2 -> v3:
>   - Drop BR2_PACKAGE_FREETYPE (ENABLE_FREETYPE is Android-only).
>   - Restrict Lua support to 5.4/5.5.
>   - Drop BR2_PACKAGE_ZFS (libzfs is dlopen()ed at runtime).

Thanks, all my v2 comments are addressed.

I ran utils/test-pkg with the default toolchains and zlib, sqlite and
Lua 5.1 enabled: armv5-uclibc, armv7-glibc and x86-64-musl build fine,
check-package is clean. With Lua 5.1 the CMake cache now has
ENABLE_LUA=OFF, while sqlite and zlib are enabled.

I also checked the remaining Linux options that are not set
explicitly: ENABLE_WORDEXP checks for wordexp.h and falls back to
glob(), and ENABLE_WCWIDTH uses a bundled table, so neither depends on
the build order or on toolchain options. The backported commit is on
upstream's dev branch and not in a release yet, so the patch is still
needed.

Reviewed-by: Yegor Yefremov <yegorslists@googlemail.com>
Tested-by: Yegor Yefremov <yegorslists@googlemail.com>

Regards,
Yegor

(Review drafted with help from Claude.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
