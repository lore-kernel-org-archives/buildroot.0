Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9E5606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 07:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ONgHWXUI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSHd/c7I
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2129840AAD;
	Wed, 23 Dec 2026 07:32:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fzCd2m4XwVxj; Wed, 23 Dec 2026 07:32:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 45BE740AB8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798011126;
	b=qB3ngDHhBpANnC5BYr4AbrygVlAkFZdZ1ZsQBS5lx1NG27JIx/RpT/+bt829PTyM3kIt
	 hxD8sD22+BOGAHJZb+QmIvVrvGqfJXRjHAIC2UNpTC+GoC4Kojb6XTxNjBoW0swBzSKfE
	 ebLmmrmaC/ZMQHWFPGkhv/avTiu33/RDktutyMxNXDOBNSnW6Rq73rzSjNePkAi6z46XF
	 K6kRyduXkaTfDjwN1NFf/xOdcXXAIkkVy/GohLuhBum4C+bx7f1N/5hZjbyiIsdEqp9+H
	 yjeyr17OLyhJyQyQbh2LSMQ5pEjGX0u44z7QSNBKdX1+aFlqUDSk5Oayxb0zFd4Kh7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798011126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=nwn7evJsV2GQmdy28bSYeVydLa2ByYctAuXkF9KMfJk=;
	b=ji2qVD068jrkL1r9N6zEOqXHkGX1MXclsNcvnnsMnL36D14TYEqvWuLWu4eC80e7kaKU
	 HQyjXq5cFJfR9p57gWimU7NkgUHaCZpkmr8b8W0UTzolNc6u9NqoAq1IWXgqwPEJngVuv
	 7RCF1wFZgSScEQYUh0L8gGt4Lq+8ajKWR6gQdXVfBe/vjoQDBnbaLVwZYNXICglysA4Js
	 Jo/2Rlx7D+tc20zozbYiobP8DLiT0pZ6bcpCWSvId/knpBkqywG84TjSq6mQws7swhGMg
	 oLeJTfczfsqE0aVSK7/WJfEQP9t0w9pbk9z5KzBRS84lPF79ApF7JQ/gUm6poxmMr/g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jSHd/c7I";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798011126;
	bh=nwn7evJsV2GQmdy28bSYeVydLa2ByYctAuXkF9KMfJk=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ONgHWXUIWFgHxY0asZYHhI+48sBNpFGFS2m446fbZ7Sp7gPSpdUKEQS5bc67O23BU
	 CzUB6GGSPZlp7E0+D29J9wLI3J6UvURtVjXqlV2nZq0gQT7w9A12FT/CTQdiJcy8Ew
	 tnV5L1C/kxCbicyvK1LF23WzTvcW5wDuYhJJsu8j+ioZqVqUK07mpXs5FJB5IZpB1b
	 ULGTJtzaMm82GJgVC5P6u8tnRCvYH6A+7UGZQO+qm3mIpvjzKt5Zhq961woIj5B9e0
	 vMj35kDCQymp3CcyY/9tVNGOc/3SPO0NJOT+A/ydhWNKVs0/D6Bb2QkFgR6bcQo9aH
	 Y3XVHku1BZbdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45BE740AB8;
	Wed, 23 Dec 2026 07:32:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1DDBC2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 07:32:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0357D40AB8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 07:32:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Seg7LNvDJTzC for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 07:32:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0711A40AAD
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::532"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::532; helo=mail-ed1-x532.google.com;
 envelope-from=janne.m.heikkinen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=jSHd/c7I
Received: from mail-ed1-x532.google.com (mail-ed1-x532.google.com
 [IPv6:2a00:1450:4864:20::532])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0711A40AAD
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 07:32:03 +0000 (UTC)
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-6ba12b00c76so1663136a12.0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798011122; x=1798615922; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=U2tDaG/aOpL/6iuReN9tTVahpOGEKdDPOuMnVAWzPzo=;
 b=jSHd/c7IaTV+FMsZ+pLyhKUvVR5ZaQP57XiWi3zunXIJuiVCjXYJyAhSAYVZZKypwM
 EqPbtPDy7HRPlndrpy3YnDRRZONhVjQEwytFiOMt4Ijic/wX703WHTvV2yIvPzSUdZFA
 sJcejgfFAjz4fQub2bOEpcOpl9buNVm/E7PjDgGPhLuLkJJVaQJb5ykQd/W5SybO7xv5
 aK/wIBRoIVSG3nyv74itFVCkpnUIjCH6CJhoJwVDAGBsWYbtGgIAQHKVtjl4mV9J2QnD
 6ykyz5ZIg1JwbgRQYNLKxCCQzi7P/+SpKmMwOPTQpaYY7iR/LS4oRFT93YgV9NInaRTX
 un2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798011122; x=1798615922;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=U2tDaG/aOpL/6iuReN9tTVahpOGEKdDPOuMnVAWzPzo=;
 b=UQHCKjb05us7bSx04HbhjeluTZNc5kFcXxrvmebN2pIFLlS6BUOwbFoomeR6quFgPs
 n0TD2jYcdhvrIEo4LMywP6GQQCOAssmcY2aKyeZuG/vzbXo41bYS0zyXZ7liNXZU2wxt
 ZQ77ag8izec4hlRtzEPr69JN/tgN9+eWKKJjtAuzRX9HISay9Gdp9xab4J5YNz6BcaKc
 +MiZkwDVo/kTikTyrWrxABeIbPdLk0eRDjx5optqqXpzE9heMD9XiyUJy7MAGJSR2Y+r
 oDGKjqQ0tmq84jHygyk3XLVI0E1sFStHUy1dUBckg0A6IZh/EFCX/qCXoq9Oi0QU40G8
 URJA==
X-Gm-Message-State: AB4q+uFDAulyTEpUouG1j4R2xQKxuKyhQV+RyCwxmOLhkpFVmUOe5KdB
 gL4dVhaK8rbe4OiGtPBCrwh1LP1158fa+xDMvtMFdhCiIySxo8vQe0FotZvsHkhhtouA/m6nq/Y
 F84JvvzUXNnsIrjE4cONDqSQ4sjrZQ63Nv86C1w8=
X-Gm-Gg: AZFdTZeJlTz/39W7FRFiqcBgsZi3xSvA0lC9RA5RrMa0IrpgBizEEFnC12rceuLwmZk
 2qGVJi2+AaWzVq8Nn9/JeqyU/XYlN4gCM5tgydTj4+ZrcrIKTSeGh4Oh0Fl7ZewagYMkdlFMEMw
 fhJDlggvy+jMC1DUlSeElnPK0BMIKsWuHaRxtgSbVkdyLdAhki3M5Q2etZR2AG27p2rVwfxUJc9
 01DZhr5IGsOXBcTTQfgSSydqglITsDFzoLIKKIRpwtRrJ4swLFnIrCtVHTZpNoHX4XS5rgtPkgn
 x9IL5Fg5hW3zHOW+wEeZfOzM/8zq9tUZjMjwgWEKoqApm+N3z5p11AXYJEzezSAYSLW+tlcezvy
 9rNV+WW0r8VkzG2jCdiWPHCTZ7LjLNsl6IYm5S3PWMI8I4H9vjAbrrMpt0Z7A8qkaxx+BdgbimT
 DT08TMEeYt5dfGTQ==
X-Received: by 2002:a05:6402:1ecc:b0:6d0:340d:3087 with SMTP id
 4fb4d7f45d1cf-6d2ff9c7792mr2823330a12.28.1798011121640; Tue, 22 Dec 2026
 23:32:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222112648.51769-1-janne.m.heikkinen@gmail.com>
 <179796083024.785364.8010967747370298705@benettiengineering.com>
 <CAMEJZcEmuTWOqnhaqm1YQ_uyDzds4iT9ksqfLqcAxAKvra9grg@mail.gmail.com>
 <1c637968-4509-4a29-b070-7c31fdc522ea@benettiengineering.com>
 <CAMEJZcEm4XXLVx3eHG61CALZmWqkUR5xNQB+DBbnaWXQW3qiiw@mail.gmail.com>
 <5482f465-5807-4b83-b0ca-b340f79ac231@benettiengineering.com>
In-Reply-To: <5482f465-5807-4b83-b0ca-b340f79ac231@benettiengineering.com>
From: Janne Heikkinen <janne.m.heikkinen@gmail.com>
Date: Wed, 23 Dec 2026 09:31:50 +0200
X-Gm-Features: Aa3M54o-gpxhnjBfzT6muI2pVNdPHVAOYMqiyzmuM8Ta4TGHXofzQ5NBgZXR1VM
Message-ID: <CAMEJZcHjXuCrnCN_AoTDk-r=KrQE=WZGdA5huhSZgV_md4t2gA@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH 1/1] Add ne10 fork which is maintaned for
 Buildroot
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 at 21:01, Giulio Benetti
<giulio.benetti@benettiengineering.com> wrote:

> You could build and copy them automatically with package only if option
> BR2_ENABLE_RUNTIME_DEBUG is set, check package mpd, what about that?

Yes, that could be done. Since that test library was added to staging
and target also with the
ne10 version which was removed earlier this month, I'd let it be for
now. I've now made
first ne10 release, which is v1.2.1-br1 and I was planning to make
v1.2.1-br2 in January
because I now have to do too many other things left for the rest of this year.

BR,

Janne Heikkinen
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
