Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9A1606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YYVqkPL2;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKEFSJ+n
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F555605DF;
	Fri, 25 Dec 2026 15:32:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oFTZ2k-CTtON; Fri, 25 Dec 2026 15:32:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C11B86062A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798212749;
	b=hpQyC4KrZLUh2FnB4gtottghRbwzd48exVA6xjmPJ35vfJlRkNtb1gjvwxJwA7NHwOhI
	 UtKOoLItk3LFCFviQEbvJmkP9OF4xCcjNkdFtr9UyDP5Xesy0jJcdXa0MgAc0O/M280Yq
	 MG33osw2MDWPuLSD9L4XNItHoAfLClLV5E5RaWyWXqxL0lR0ueyP0gj1PHyk4YmgiWfCH
	 kKESKT1bZaYHA2fc2Wp/WB2bhmkcH5LAQxX4VPDFM7BVPd/vh4KWu7m1Wza4eZ6FFqUCd
	 6mIgpNg15sPf5giSM5w18J8C2gWz2ALoLsU3DtZNZTy0msBHB8Q87EaQsSXGlhySZVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798212749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eqxLggdTaPrFdm8jWfqz60B0Lis3YY4tW273tM8jjtI=;
	b=VSFRw/Both3kqtOFLIb2ek/FP8N5SuUrSRl2jR2fHfEgxjuZ4ZTJuODugUFnT95YNoOo
	 04lapqx0OoU6FTfj8G3nYooTvr2R/JrcX9GhEnMWJJuMRm37QUEt1Siew01w0xDlqdjrT
	 F6qMKzuIYYwRp1MqHrdsy+XFg2XR2Y5srt4cKa9HUa3DH43wYdQUreDNDgk7xlzD1J4cG
	 +4gF9Cv8aa6RkNioRyAorlBd+rq4dzaU6mhE6LpZSrsNfzI7bScamoUPyOPZrDTFUd8ZY
	 oRZ997mmY6pEsic2f7VS7Pww5YURt2hC1hv80fK8ExTJ7PzwrFgQoCjOT1yR8kYzXBA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798212749;
	bh=eqxLggdTaPrFdm8jWfqz60B0Lis3YY4tW273tM8jjtI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YYVqkPL2/RsF6KH3s4NWjZxI3oCsWD11V+yDizlLBSMtoHmV1bgLEVfTkQ4pICYPf
	 cLQNUS9REbqRGAPByXE71qPqjGc6wQs178v4dp8wWb93VSDtneIooOF+C3kWx1oRvb
	 oQ884bjknPHegj45swcJOBD73jNCpXQa2VNmbh++YZkybN70Lsztr3OwQtbm4qRYpx
	 7fgoxJUevNLXsGD1Fa83YNitCW83BadzrjwPZBOlv6Nhvf5Oka4jal/ItwSrTEBArw
	 Kx+QnzG3VqLxo7hCSE11MHaULDRZR8mXyAleBdIT3T/4CY8V+mvt7Cbowd/4hvMaPq
	 wy5toBkJrqcqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C11B86062A;
	Fri, 25 Dec 2026 15:32:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A7E722B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:32:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5B148400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:32:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aQBBFAV67pgg for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:32:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 64E8140068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hKEFSJ+n
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 64E8140068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:32:26 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so2264468f8f.2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 07:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798212745; x=1798817545; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=atmlBXFVtp9Zro8T/kWOrrY9JlxaooSNhvX2La8ZVVU=;
 b=hKEFSJ+nWc/mELTxg+7IbwSAEGkRcDAlaa8bgPp8HJfUFSH/p+rOiEZ7IA5y4ixPo8
 TQeFUXGRiXOknQluJ2eyOAKhK4TtNZVzkFy/tRyy0vexfOrWj7vjCGuPBGvB310a04u2
 10kDjn8E8Qgpoom7f0DjVjd06KWqbodRsQtgNCmCHSkC86MQdiRZS6tQzxaAR3Cyl2lp
 RBcm06l0C4OuKXytP1jlLd5Bx57aw70g7I7AC2wIpFKnd9l5z/DyJ/tWqoovOHMCD+6k
 M+BEPa66WK/Y64BFuQitBKW9TvBrFgzUSe7aVZyMlo3leT8Gvz1/gcrQp2zrsXYRvpXg
 JkMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798212745; x=1798817545;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=atmlBXFVtp9Zro8T/kWOrrY9JlxaooSNhvX2La8ZVVU=;
 b=cYd/XY6ZlbVEuQZUr7m5eG9jfuyERj6BQ+U/GnmtwRm0h/TyEI8/oP9PPoOhhbPlIj
 03LlmKCbwDbsslwa+VPNHWlXy4yvBdSK3ZzVH3pXqEIql7Ulc+32LsxcgIBjZsM1VT3Z
 FFh1qhPv4/MsFBaVh/VZ8c5m47HNArAhIvcB1tJzZ4dUzlsP0ZGwkF56b4GBZgGoVS6l
 Mpj5nvqGATVzmKrybY9he0Sm9KprT/OR5cg4C7lCIWpfQDrmpYGh4SLVR0709DXQ6iwn
 XKmpncHMjco+9HXVp1CC4HpU2IhRfXdJmbP/WCh1nYXDd+lIJyhsBLdY9VDJwXO4Vkr7
 v/yw==
X-Gm-Message-State: AB4q+uGHHGMytcTcBQ/EWIYckvEhDe/hUJqGBOdNaTqeeEb0NRYmkha9
 d2GPnBvSrXsmOyKq02Jtt2TlPMLJ1ocWAqjDWTmdlmeZ7qn6Rbb3ckNJ
X-Gm-Gg: AZFdTZfZ/EN0nO/6cPAqZ7Et1K0lsnWZZrWtC7aI5TUTz/FafnqSboz3l9ujJ9ZH3Uj
 VTBLhIjlIDwQotPhZfS9lV5MmaFsHYjsGL3qowJOMF+MkVdu2fxKubhlIJ4TwcE4Brk9ZgP8q/Y
 nu6OdhDSEFbMQ2raOlloClMVvSINgJVaU7XOVi/pvxb+BliA/udy6zWeXdjOsh/Mb+WYHVdyNSN
 4I6Y4RM1VZkDq1y0ftJBK1P36q/I33nrgc5q8GnZardRzkZmwxmAJQOZOkS3XGvos85irs8Hqhw
 Fi6f28GDK2+UEuXuY0QJ55heqX2ac2OgbZULf/pU+YiyXcpvsb8RoyixI10meDMFeGOwcW+FJCh
 ru7zbPNLZ/3hDDG6+uK2sNO/EMqCOc6O2dk0f1yaE3ixVbQilOjo8VgT6aEvpsJ3Q4cKVxXYbCc
 AtkUQdfdO90NEVrfj+TYFf9qrMGR63bd4XuV5C4ktd8SzAqiA15+RQZu23b1CcU7scI2SBEzCnd
 E6c0/hCa+qjM7N5WCblX4E9ngC18kiWEErpm4dZzYwaKQ/LycfDNUMGrEYaZnYbka8P3h01JJ+j
 Z+F/+ff1UJY7eaR2UpR3D/ROM4riLu75oy7W+0esNbAD9a3fAgX6nnN7Z4Dh9dl/WLUdHdoy7NZ
 IQgFj4SZ70JdoSD3Lmk9qGUxDHFpA7qm8XFUoWdbGqJMluOxdVPmFJ5jMV+CuDCSwrXvgrFe/RF
 NwQRVkzGEXpQ98ziZ8ziOCSAOQkzgMGUNhd8VYqsg/og0S6hRdoMeKgvT0RYxum5l407XCVWAB1
 +o=
X-Received: by 2002:a05:6000:4387:b0:4ef:f1e5:f376 with SMTP id
 ffacd0b85a97d-4f00dc0457fmr19821104f8f.39.1798212744973; 
 Fri, 25 Dec 2026 07:32:24 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-19f7-25d3-f5b2-5961.ipv6.o2.cz.
 [2a00:1028:8388:a84e:19f7:25d3:f5b2:5961])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm25449341f8f.33.2026.12.25.07.32.24
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 25 Dec 2026 07:32:24 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 16:32:22 +0100
Message-ID: <20261225153222.94974-1-pepe.schlehofer@gmail.com>
In-Reply-To: <ay54LltlWr7ngBC5@windsurf>
References: <20261225134947.64959-1-pepe.schlehofer@gmail.com>
 <ay54LltlWr7ngBC5@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/skeleton-init-systemd: fix deleting
 the copy of the target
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Thomas,

On Fri, Dec 25, 2026 at 03:05:56PM +0100, Thomas Petazzoni wrote:
> Wouldn't fixing fakeroot to support fchmodat2() be a better solution
> to this problem?

You are right that it would be better to fix fakeroot. So, for now, this
can be dropped. I opened a merge request for fakeroot:
https://salsa.debian.org/clint/fakeroot/-/merge_requests/42

Josef
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
