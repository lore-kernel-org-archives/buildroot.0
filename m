Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F265A606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iiGkRNjm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aRY1PkCv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CEFF640C5C;
	Thu, 24 Dec 2026 07:42:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 41d5H4cE3zfn; Thu, 24 Dec 2026 07:42:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0318840C41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098130;
	b=RukWssptuMfCR8JPcrDzJFo4fft3k4aU2smLBlzIZkt7lgrAE/uUE2BgQxfbBzwaW+O1
	 6oiZ/UulPRfxRlDjRx0JUzZCwRfDDKT612nXG+ZjhDH/j0ySfHA3n5Q1IVWhLd3NH94yw
	 9NCT+cKlZk3kGUj4BQoByuKhS4dnGYmA7q9dMBovg9HIFScikYtY+/29/iAA7RXQATGzf
	 oy23kjGdiOz1eKeoRNv0vyutFV1VOCxs53xvjdCJjKoQ2RqTBtog8ho/8h4dKYcRb/QqS
	 dh1mzsl/BohnTqS4RH20MVIjqFrsa37oFGBZvGQmvuCEmAwB8Ck4VPfCTT6cnSGdz7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098130;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=S8dwW01WN3p4F6J7XV1LLYwXNsjD9bdbq8aDJR+7rvs=;
	b=rEeSbiK1cFKWUZBjnxXgQfi9xGV/hG9GphTnPn1PGQKk5V9CiVyTATOwqQIcd5N2sHDE
	 jkYwVT9qj4WuXmVPAih2Z3/JHd0JXRQEUuNhkstaMFnxn0qVorhoK9liz3VU+ktGAzXPe
	 ETDMaLGLP+ubWSG7RqYVcFf8p1Hd8+PldwO/5uz/dxHN9/KUw9PheeJRrfk4fA/Sl4CiL
	 qvVaWRuUKWZ8v9LAKAnU0UG9Q6BU0eq9kq4FKM95GQo7efz5+O8DKFXE89XDEBomo/CWw
	 j5WjpA+RpLidjWYjsPh/lK5WkYv/cPxVDi1/I6e165OJ14+6d15ZXgWgyDZxk6uXZRw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098130;
	bh=S8dwW01WN3p4F6J7XV1LLYwXNsjD9bdbq8aDJR+7rvs=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iiGkRNjmtEuh1ZK9lMILZC4mMiy36kQRty0BcWK47R6QUnE6iQxC/nljU/wd1Ijv1
	 G4AZ/qC4uahRKjVfzb6xHDHh4AygBtSOIMScaeLoHGDh+ZuXnNv1eKgvxLZRAhReM4
	 n2sp1bVGqDS6GBlS3mu5CQ/S6qSMXY01PI+I62FypyJnWSRfCiXuvg03n68tPIz3o/
	 ZkUFprAWe/JSIrfwlaLrGb6PArLM4T3tbK5UutbFzcc3JahG/5FYIJh0kOH0T71bLX
	 CXdoYOkNvh2+4lshvh+uUjrvAX8qG3BdwAt+6f+iM9VYeQMLQiavsjA+4jd8CH7kPD
	 oXlpl8ePVeTKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0318840C41;
	Thu, 24 Dec 2026 07:42:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E6F4D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0B464809C2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Odu-W20pSI8U for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F15848096A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=aRY1PkCv
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F15848096A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:05 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdScxJ1x3iOfWgdSdx6jTR; Thu, 24 Dec 2026 08:42:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098123; bh=bxJrDlzYXes/tTwpbMWaVELkXjKpton/Neoa7Ngp6Qk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=aRY1PkCvpz9Hl8UZMHyoDSgLCYP3wiz1hPSXucSDd1V7y+h0w5R7KsRvtdfSyfALC
 v6JSwf+14HqxVZpZ69Dube2m73uJ1VC/v2pxyslsGW4VwnXlhaZ42S/Ys6Phy4likS
 t19LNXmFvMZDVU2TvSGrztdDtLc42BbdfQ4VXt19V6yCj2p7I+6sLYTj/8vnOG7LU7
 wREEYWmbduOzImxzAP6QFddI6HW4jgW/so3k4CYpU9uSWwXr4zGQnWaQNhY3LfDIh9
 nZwcuw+y4RXB+I0RxyXdeOeE/wb55yBD6P14v+qPO7GlzunUQpwCd19Hrh/PXveKY+
 cY9Vtyl6KRTeg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20230919042236.557974-1-james.hilliard1@gmail.com>
References: <20230919042236.557974-1-james.hilliard1@gmail.com>
Message-ID: <179809812344.598798.11719343331508286128@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGkn9XMgcohIInTYHoitRK8NncygkNU1+8qLobacBWmuC4YRXAFvo4h/9zfMvO20MGcts2hfjIayMge81RHNEDJJ36B+CvAhzVclcLGy3Z7f6oz3fbx8
 qIcCgWrQ1E0NX+pm+X2UQr1Nh4GnIJBkbH6OxaZ1tk4Q12g5TKsQGMU9TAvmKbj8qt4puYzRuKFzr++yLB/86lcjaRbh3I64sMZXvjlHw7hiYp/+/Y8TjLI3
 K604tp/23aCfqbeaDG9ceQnf3jO3eFgm3nitH+6ZNhc=
Subject: Re: [Buildroot] [PATCH v2 1/1] package/swupdate: add embedded lua
 handler config option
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

> +config BR2_PACKAGE_SWUPDATE_EMBEDDED_LUA_HANDLER_SOURCE
> +	string "swupdate embedded lua handler source"
> +	depends on BR2_PACKAGE_SWUPDATE_EMBEDDED_LUA_HANDLER
> +	help

With Lua and embedded handlers enabled, leaving this string empty causes
SWUpdate 2026.12 to fail at link time. I got undefined references to
EMBEDDED_LUA_SRC_START and EMBEDDED_LUA_SRC_END on x86-64 glibc.

> +SWUPDATE_MAKE_OPTS += CONFIG_EMBEDDED_LUA_HANDLER_SOURCE=$(BR2_PACKAGE_SWUPDATE_EMBEDDED_LUA_HANDLER_SOURCE)

The empty assignment overrides SWUpdate's default swupdate_handlers.lua.
Please either omit the override when empty or report a clear
configuration error. I repeated the build with an absolute path to a
small Lua file and SWUpdate built and installed.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
