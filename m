Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3968606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QwQymWqt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AZ/OiKuH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AAF5960B1A;
	Wed, 23 Dec 2026 21:50:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yCsLGYtt1_r5; Wed, 23 Dec 2026 21:50:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 248CB60B64
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062626;
	b=ZFZWZ4YR8KR/EJLiBi+Iv0wCnJxoJtqO+MBGuuQ9eXipZx1Y75omaADM0zBJIywHdKNr
	 6wJV+hX+yFGcCykluHJvqjaWm2xNWEQxx2yxobfYJRV7wqPWplFGbrLC5z0DZMbxWJMOs
	 bezXvQAiQ818p1BcxfZ6TsNIcnjjg3mTF1FyVuoCfDqWqFXbsRjH3bSpFlJH7DNl4RuBh
	 8J1zMHDYAvjZmN0SGsDDxxsc+hvQJP3SkoHcVsQ8QiYWqBKeDRn9ISDGEFg2l0C/H3ouR
	 7xRYO8SYuD3EJnciuVVjDH4DRxUG9DsoKpIbx9mt4gYMFJRgcb0tPxp89l2kIf2Bpug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062626;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=tYQVok9gwe29E/wBYwlP7zISUmgJnoWViPb0iCXQFBA=;
	b=pwyrl2vEonV3kZgfrq0dvXEucpK468VxVmL0/91RPoLBdqGQykhalYlyGipKyeTyJ3uA
	 1q2Xz9FwFMjubWC77Tfko/l1ILZJ4qSTcd/fTb2M9WZeCBR4BHnOMvyUMJ3KHNHJg2z/g
	 5MA/p++uFISAdOOt6ln2O6NeR4GWVw16Ne6UpgDgDGU8nzFHXJLyX9CE1in8L2M3B3gdg
	 YsBy/fhgi7iiL1IDP4dmWeEtWyOfkT26mWec5IHuV4hOpMlDeBXSg2fe+39I1yRkdOiQc
	 cuAYc4pgWhZ75AWsCMzg5KAZEIW3k8TdCcMNlGyB7NIePgZi/gV3UHIUuAX70M4JnsA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062626;
	bh=tYQVok9gwe29E/wBYwlP7zISUmgJnoWViPb0iCXQFBA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QwQymWqtHe0WaPeFa/47gMIcizn6K5s6+oOsdszo7Y3vFlz++419rQYrMaPbcZYBP
	 TKlhHjdyC6DaZMG+SDeAAhzKewfHJe95VtuzX9HKom8ojQvVhZ8KA1ojPuEbrfcHxX
	 IMEQ8EBvUXfTTOK1wPIYVEA+Ov6cm62hYSHdgwcZWX5ukdj92M4tWet8pyl1PtMkU0
	 +x1KRwJlkuWIc6KQndU2HRDYsQMJ72/V7ZwpqS658CoS4YAeQMN/dytcYs4h6a6VLC
	 bvhzi5mnXQr09oMLKeDLUN8LsnuGnzVf+UlSTvbjExJ2q3i+I3e0O+e4K9Q1oCjXQD
	 b5ss1lzlqvowQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 248CB60B64;
	Wed, 23 Dec 2026 21:50:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3810C1A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 29C1A400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JsMS-IA-P5EF for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:50:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1FDF14008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=AZ/OiKuH
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1FDF14008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:18 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUDuxpeWNkTaPgUDwxQkSh; Wed, 23 Dec 2026 22:50:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062616; bh=zIFvWwRDBKTJhdgkdXL+jXY23Rzv4WdwjqIqBTqf7FA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=AZ/OiKuHjTKKezQm6uwfklTxXJS/J+6tTT/V3K1xTlI9OhyPa/CGdKvdih2bxld5R
 XfxfygAh/FEi/QQsPUOPqHkS/2KlcnFOEX30ac0w/MkMv8p6lc6XMCz9kMUI3AafbK
 1B3pqlZh/xFCZXmMl7GbpgWw1BL/bGI4crr23Ysna/nLgIl6IH8SENMeKdczFevAbJ
 F8mMxy35B3g61BPsr011YFElp5PKb1Ji/fsEHHWtTZA1odf6bMFsN/u/CQoYoqRmmn
 M/gc9c3p5dhxrkqdnJ5g1TgHUbToN5nstFFuDenOUGXa2XGyJ23qir7ejJWpaZrKwH
 BugBSKpfQIdiw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Tim Gover <tim.gover@raspberrypi.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250218123648.928906-2-tim.gover@raspberrypi.com>
References: <20250218123648.928906-1-tim.gover@raspberrypi.com>
 <20250218123648.928906-2-tim.gover@raspberrypi.com>
Message-ID: <179806261675.1821916.10574842183130468042@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:50:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOBIkfC/26gazmScblA4T2G2YJvXeThxjpigtaa49661uaJeLfp3USWcoFUVKvmBK9b1zK+U5RhOR+KTj7QfZeiTLOpmUKahcUdc0fqMkjZVbjmT0YF7
 glvuw/C+yLVheS9YCTQLlidPWsOm3gryXPhduNt4MhmdjrWH/2ZF9dvg/LB4XACTePL3gVjFIXpKm51losXs3OlTu4N4Car+c/161RKpuDUFIku9Vd4TlG9L
 ICBkq1lfJ+9fdk7cx4aU+fvpFeEMRHw8W3gNHXJVJbw=
Subject: Re: [Buildroot] [PATCH v2 1/1] package/rpi-eeprom: New package for
 RPi bootloader tools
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

Hi Tim,

> +	select BR2_PACKAGE_OPENSSL # runtime

The rpi-eeprom-digest script calls openssl. I enabled the package with
an ARMv7 glibc toolchain and BR2_PACKAGE_LIBOPENSSL_BIN stayed unset.
libopenssl.mk then passes no-apps. Please select
BR2_PACKAGE_LIBOPENSSL_BIN for the command-line tool.

> +	select BR2_PACKAGE_PYTHON3 # runtime

I selected rpi-eeprom with a static x86-64 musl toolchain. olddefconfig
reported unmet direct dependencies for BR2_PACKAGE_PYTHON3. Please
propagate the Python 3 requirements for wchar, MMU, threads and dynamic
libraries to the target option and add the corresponding toolchain
comment.

> +	select BR2_PACKAGE_HOST_OPENSSL_FORCE_LIBOPENSSL
> +	select BR2_PACKAGE_HOST_OPENSSL
> +	select BR2_PACKAGE_HOST_PYTHON3
> +	select BR2_PACKAGE_HOST_PYTHON_PYCRYPTODOMEX

I could not find definitions for the host OpenSSL symbols or
BR2_PACKAGE_HOST_PYTHON_PYCRYPTODOMEX on master. These selects have no
effect. host-rpi-eeprom-show-depends only lists host-python3,
host-python-pycryptodomex and host-skeleton. Please remove the undefined
selects and add host-openssl to HOST_RPI_EEPROM_DEPENDENCIES alongside
host-python3 and host-python-pycryptodomex.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
