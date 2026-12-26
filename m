Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63821606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nAATDFdi;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=PR/g6Duj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C33E605F9;
	Sat, 26 Dec 2026 21:55:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n6y_Yb-c38QJ; Sat, 26 Dec 2026 21:55:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 58DAA605FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798322116;
	b=XXrGk71r0DkWeuNgsLYNjk3rxs2VkYpJ60gjNpU0jA5e9M5/6yFK94l/twso1Aa0uhTX
	 D8lPjtRGiY0ti8KINeAOVBZyYxFTQsmzPWP9vHO40LQ9T9VFUbQ9Zw/YaYqXMvA0Rn43k
	 t+jxFsqI77QXIVJbXi9LGie1lFoWjYMQmCCnnEECWnexsyKykHaO+01UApv/lY6CX97WY
	 KTBglfk0CXX54oQzRJ3YUQ2er11fcepKSW5zETqCbbAMzonkgXqbh0u+UOzg5YIL5H0Pt
	 Cj6H0ZdIn0m+NEIQxt/xco+8tGv1mSkEuSgAvq0odTs6bFqfdzxleXa41W7nuJCBFZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798322116;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=X5RyKob8spA9afEJbk7LADhH4j1AC80vkDTBT8Mt2Co=;
	b=GP3wfPsURLjp8dui8qP5XIf9klVT2f7Y32srTJ9YXkUQaitn1o4MWg1zQRC/PD9Eqk5E
	 jXqqjFT89ePSjx70EnUa26P7OU0+NRdlscElz8DyMY85PHpLup/85nhA6ix7fkyBC6vb2
	 w0qbh3IddWBbOOqIKIbwhvXuyUuBI6g0kVobqM9T2q7DcrDSMXOmtb6G0eboYOZxiel2C
	 202QFSdMK+0gN7FFQz94JCPamKMxrBUlOfu9h6pcDdfMNc4IJN6yVXmN68ehUWixZIyEc
	 PRgFbcq4j6Hd6M++S2XtUTflGNeyJ6WeOdBa0Pw5JC7MXqLKoSUM0r8f4G0o/W8vh+Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="PR/g6Duj";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798322116;
	bh=X5RyKob8spA9afEJbk7LADhH4j1AC80vkDTBT8Mt2Co=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=nAATDFdij/RZ+m0Nzx+oy7odjJGr1PjoTh78S8HQdMBC/RSEfveMkvYdbDQwjpamr
	 V0JAA22WmHhOCDXp/VplieocaTSDRNknRBSd83TIkZm7dWeEMPQMsJFvX53WV5JTvz
	 kXOZS8DZY/1vvBykbjo67RnpgUdfrdKW/1/dF4UnhzVt9nRSnkVu2+UZ8rphPJAsp1
	 AURJlowoiNHQwj93xqKKWqys6jYW3DpYCN4bF69boR3y8S07V91UcEXcHjBLigdLIQ
	 DZzMxgjHYtmLjPIMKxtdswFjwURiuqBjw62FMXN9OFCQS8vrzvfRaQpCGG9070n2lo
	 4yYOsnA0/0YUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58DAA605FA;
	Sat, 26 Dec 2026 21:55:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 03DB92A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:55:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0132D605FA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:55:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J-z7yKJZMUeL for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:55:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 10A9B605F9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52d; helo=mail-ed1-x52d.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=PR/g6Duj
Received: from mail-ed1-x52d.google.com (mail-ed1-x52d.google.com
 [IPv6:2a00:1450:4864:20::52d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 10A9B605F9
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:55:13 +0000 (UTC)
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-6d0388e5a53so6712271a12.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798322112; x=1798926912; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5iCquaZKSfO0Gx0ZO+giPK9Oxne5ziPAY1khqw0TS0c=;
 b=PR/g6DujwbrHgkaxbm7/SEZRcU4BEzXWFE1zG1xrN/HhXGwtdXrHUROzye9qpToBFz
 JKN17ileJNkyMn5VpRdxLMeDtu9HTAaFr24wjhWx8c6PSnfIRTtF+Zq5x2JkxMAcmL4V
 inxqyVurjnnnMEou7QFg6xzzdhTtI4aAR4ZIQznRfv7lOMpZjRE7oiQdsxMH1m5UUo7E
 WTlCEDABfcWdqx/CuZkmV9eYyS4qVMH8vK3HzZrroBHr/hZIvIfYJhxBEj7FOkROCA07
 muX6HiWmYzeWmtTy78lkIXhvMpfPAnXEhQ53LkV8sIIHf+2uuvgrg9qPKz/1x7LFw3L1
 RCCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798322112; x=1798926912;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5iCquaZKSfO0Gx0ZO+giPK9Oxne5ziPAY1khqw0TS0c=;
 b=lH6CbqDHJXVvU8+Aaep4WQ59KAEPs+WBa+zr02O5kZ95AA23ZMaqEoq/Yvfs/XgTBR
 J3QwxlKlgGpGwwApL9XH2UYF25L4EB+i+KctYLk7Rqf/XBDacloqqVeAMhMEqdtfKZLV
 bGZVEfuPFXJwu7gPNbWunGK7J02rVCFew+eS7g4+otY6sG4rWuThS7ZlDG/G779kZ1s7
 ApGMAbIjk94DG8qeXVR81I55s2Ps94LTmc6ieP89TNNvLEiHVZZQowddJi3tFrCqQksr
 wR/ayGBYHuyrpuivp9z2ZczI/GH5tmh5GnzaSWZ4TkBR9uQ788U1hAZOzgJVi+tu24QB
 UaUA==
X-Forwarded-Encrypted: i=1;
 AL+hErE5kbh7xtbl4m6DfsGv/lFKfPJf9wqRV/xWnmFIo2QuXseK668i5N1MR4N2GFbzxwoBkwrmSI9uLmU=@buildroot.org
X-Gm-Message-State: AB4q+uFzf0GvMYgjUZC80khgS8cNvEky6EuK3vLTRzrLDBFo3ebahXgV
 9k05v0A1n6yfeVJXyr5vWvRVYxJQ0AuYygVVWUhcg/tec1VCvlVPzFG3
X-Gm-Gg: AZFdTZezlsWwSpYS5PoZ3hQ/b574MmGo+WMduiSZvsLl7E0WbZJLBPPY4YbjWO4iax4
 8njAGiUw6RO3DA8AM0iMQyGfbzAuWJhY1q+RyojJsW92YWkbMNtDIk+T/GQ+kDrbTXq46W8B2Wp
 gdAGfjddx7OiWh7olkZZ60dgyIEe2gIxupIdRraO+EfH/RZ1vfFUSXrTSXI1WCFRHbHBhd5Sows
 OlKSr8CLLgNmxGPjtEq4eVhEzQy4fi24jKts8NkDf4fcRWHwBKi3YZoB5eg0YtI3kNm7oqbIHxm
 /fBesn9LFxRUbqZwzePhIGM3DDjhjYYnhDb0iYjnc5D+j1GfizjfM5JuPPkUPjadABxkBgKQ5UC
 KXBZn/cObxdbOEQvg3SjFNW8PZlr1ok8NZAu5v+O8IM9MnKvj6d/AWd80IFVjKMG+VPNHutV1t/
 Cf0V2k8+QE0iMYzINPnyFEONJNfD1lHcEY7wtjgEezpWk43ID6TPAhkeWBDOdyVYZVzqTygHiek
 nzJ4UT1d4o71wOEmuPF7ilQHhS576Wwd9Vy93e9kaUGV4Qo1Q/bDXo5mIQud0VOv3WPddwSihSO
 Uhd4pnmwGJ91lStSbPPIq4z/Hd3fBHwgWy5dfeZn5xe1Genku7HJJ6chw6fGVQy1NULcEv2+yxN
 wLfHW0UJTIEH2X7CpPZZU+hdmFyU8gA==
X-Received: by 2002:a05:6402:a0d5:b0:6d3:c664:4afc with SMTP id
 4fb4d7f45d1cf-6d3c6644dd6mr5982869a12.3.1798322111735; 
 Sat, 26 Dec 2026 13:55:11 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d05609ad59sm5263429a12.16.2026.12.26.13.55.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 13:55:11 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Sat, 26 Dec 2026 22:55:10 +0100
Message-Id: <20261226215510.2838655-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <azApDHhSPdyjZX5x@windsurf>
References: <20261118114406.3000754-2-yegorslists@googlemail.com>
 <azApDHhSPdyjZX5x@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2/2] linux: switch the xenomai extension to
 Dovetail
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Sat, Dec 26, 2026 at 9:53 PM Thomas Petazzoni
<thomas.petazzoni@bootlin.com> wrote:
>
> Are you sure we can drop Adeos support like this? The Xenomai version
> used in package/xenomai/ is configurable, so people might be using
> older versions that still use Adeos. Especially in this world, people
> are likely to still be using old stuff as migrating to newer kernel
> versions is a bit complicated.
>
> But of course, at some point, we will have to get rid of this. Is now
> the right time? Or do we need to have Adeos and Dovetail support side
> by side for a while? I honestly don't know.

You're right, it's too early. Our default is still 3.2.5, and 3.2.x
supports both pipelines (as Giulio checked, its prepare-kernel.sh
accepts both --adeos and --dovetail). Only 3.3 dropped I-pipe, and
people on custom 3.1/3.2 versions with an old I-pipe kernel would just
lose their config.

In v2 I'll keep both side by side:

- keep BR2_LINUX_KERNEL_EXT_XENOMAI_ADEOS_PATCH as is, so existing
  configs keep working, and note in its help that I-pipe needs
  Xenomai <= 3.2;
- add BR2_LINUX_KERNEL_EXT_XENOMAI_DOVETAIL_PATCH, passed with
  --dovetail;
- error out if both are set;
- keep --default when neither is set;
- no Config.in.legacy entry.

The Adeos option can then be dropped once we no longer offer a 3.2.x
version, as a separate patch with a legacy entry.

Regards,
Yegor

(Reply drafted with help from Claude.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
