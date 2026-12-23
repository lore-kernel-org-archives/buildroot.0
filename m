Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E60A606A33A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PNtOLiS9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=edg02Pju
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DFA046070D;
	Wed, 23 Dec 2026 08:54:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NZV4xEakpPBI; Wed, 23 Dec 2026 08:54:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 118A3608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016046;
	b=px7s5gkmoiqc6uMEwL54v/KTKxh8hFN0XKt223dwfysYIMs+xw+IFLUUYT2MNYFvuWIz
	 EsnXDyYN7qWkhS540tzKEYq+aaxduXd5LRK0t8ctlH0jwkVMlt+TNyVZcGfUhLpOHszip
	 STbXhI3pObusM+BZD3ZdHLKqQir/UljLX5dTdE/BwF8WnFGB7kIIulvYB74fh2RIcSnMl
	 eK9OooQWT4T7MT2k3TZiWdxEbRqVzgvO4mHOlifcPbZTmxHp1iuggaRpkjSobHPyiky7M
	 162JZVc+vzWQq0nig9bvez/weLUDEOH6JqIfBT7+0jOTL8FKOLFwYlpQJQ9hQYaf4rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016046;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=BGXnTG6z5zdow+ybI31NA+b90grayJwMFCd+bmOiNyI=;
	b=Wtu2i6c8PJEAjZNJjVucN5vVO++Esv2rKpsXY/z0W4LZ1oYD3M9avCEkYh4JKjTgP5TN
	 yMOGFBSy52sdlCtqKpKq6OOtlNwEHXTGfD8OSjLcXvC5qDfJHWsmuGTiu6JT7fU7EPpp0
	 C8NxEfDEbfNP/hc3nN5hEtLugI+RghzPVZdynv10OG1dHbpDtJIakFDV2iMPqXJFJckT4
	 TVnc8h4tXUabgF7/S+0nQMiWMNyM/Cc9XTRoJXJXa+KJ1gCsRrpHPYBN+UEuyKyQSnSSN
	 y3RBCA4tSwc2K2zb4rmTS1YYE8YvJUfuRW4ImhGXDGCcX5oHh6cNpVauYRT5rJm13uA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=edg02Pju;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016046;
	bh=BGXnTG6z5zdow+ybI31NA+b90grayJwMFCd+bmOiNyI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PNtOLiS9qYWxjKCFwcELCMl4C0vFLuKLf2YfkXTEzyzqYP5qNLOJmc5YAF8XPfv6X
	 AbGrwDmvT4gyuOe63K83rDkZ/v/bu2oFWkS3LbPPr2owM+Ig5BJQPNy+7esAoHRkza
	 YaCpiUwNSF4HHw3XpG1rZnbJVUGww9Gs4NI5lE/ksRPS7qANYJSiE48vy1OeRaK+LQ
	 SF3safB828zGUpp0g8J3z6F3PTiQ3oJKlKLJdwolz/zfs5BC6kIaqcKVAWL/o8LGur
	 MqSTkbR91rSdZuBiZ2Tl10xsAis8bNhOxJJAC9YGfPM6Wu5Ykd7qK7dOce1n2lOB9o
	 0XZWAH/7UxMfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 118A3608D2;
	Wed, 23 Dec 2026 08:54:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 58E21345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4A20160A99
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Dc8lYn0D8l4 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB149608D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=edg02Pju
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BB149608D2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:53:59 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI6fx4Vjx6VShgI6fxh7X5; Wed, 23 Dec 2026 09:53:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016037; bh=eB2r62Z3U44dfrkijU0pKeYYVe8//ml6M3lfi/knT38=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=edg02Pju93Oj3o8iJR5J0wkgkzho/WWhsB1KdRlaZVpYbI2tydeKFpdRwyyAW/2z8
 SLEfUWerPJmdVkY8AFuWvBDqE7xNe13Uf/A4qXDOagyHJjU5IEgTF7Fhs7tjgSo8/7
 BZg06iozywgQJv3PmLvO6URw7QifJni6EauG32nHOlsrojY4jVE1csxu5nq1ZPotLn
 nbyL5cb7E2GCjF2LZjMJJ/ZK9ifGnYUJoK4t/WBk3y8P4JLqh7xmZ2Hs7SJJ1MrdIS
 yQymPIZzbU2zz8xgEZxV+UyQcwyg45bHP+TiKkIkSMcumwE04iILgaFPZa0TEKrm8u
 vzJ/UlY5B6+Fw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:53:57 +0100
Message-ID: <179801602129.3730859.2678811890766196529@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260428172037.2696-1-frcomdev@gmail.com>
References: <20260428172037.2696-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfI7dsLqGSR6ueXSY6uTmeHHLiYL58t9pSRIQip9dV7nXOx+cRz9jBnUmchDGZiH20iB+vD9YAozhnD6Jub6rmmaKm338WWS0EABqYwMhy/EquG3e+K2A
 hpX++1Hlh6lzP/8ClAfkxTvCuYGB5ECQ5i7pqS/kCtcmPlrFi5J2brq048CJmcrPivjmiONsqZ+84fRG48YP21cfUFr/1PYD/kFr8UHzFaqa09Z89VEaKSFu
 WYy54HusahLQ0CMX7uHQcw==
Subject: Re: [Buildroot] [PATCH 07/13] package/python-ntlmlib: new package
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexandre,

> +config BR2_PACKAGE_PYTHON_NTLMLIB
> +	bool "python-ntlmlib"
> +	help

I checked setup.py in the 0.72 archive. It declares cryptography and
ordereddict in install_requires. Please account for python-cryptography
and propagate its BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS
dependency. I could not find a python-ordereddict package on master.
Could you check whether the backport is needed on the supported Python 3
version?

> +PYTHON_NTLMLIB_LICENSE_FILES = PKG-INFO

The PKG-INFO hash matches. It contains an Apache 2.0 metadata
declaration only. Please explain the choice of PKG-INFO in a comment if
upstream ships no license text.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
