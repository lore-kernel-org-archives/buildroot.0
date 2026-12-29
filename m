Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C21606A683
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 12:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kPqyax9J
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C260540367;
	Tue, 29 Dec 2026 12:42:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ivUeyr7EIeAl; Tue, 29 Dec 2026 12:42:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D4EF940368
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798548124;
	b=Xa/rRCnDu8PTZFurixYGAMf2sftLTwPaiaNobnL6SNc4F3qvGUa5invw+Cew3oVSvyZe
	 CYsqIAyL24j5N++P9Z64znmJIUYpui3demo031sVnD+JtpWf7LefNJsXNb5d8hTom6vRT
	 lWF78KspsYh0fSufHyIOs8PVKKsj7JjwDdPUEjW9lE5qXjHStBK7gqe+9DxYOh2T48G8e
	 O91syjHaYrXKewaBAmaDANLxlFZMs4BZtFXluZjWMiVXw4zAHXOiavLry0xJDF26ikfjY
	 6zPLDBPnTias93EEv75dfuNTx5BQ3re80dAszH58DIxpPrkLgmJph80/Ih3+Uc+I1XA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548124;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VlmzlAEYZEZHoO2X+/5CQCq5d8bMWs0CoGAxjOgxfHY=;
	b=BegDPUJ3rwfSvaEuE3ZbKJ4bw52YNy+ujuwuuMjVbiQu+U+gJyfwCXUAu+YS5sg8czPR
	 XY/q7dG821R7884s37LcTZb9j5HIPXhpY/BEGdv5Loh2wTJrRZTQ4meJL7Ss4sVZvwOHU
	 ZVGrQJx6Ja0W0e14ibol8a5yIb8i4FUBAVPzOTUg9NRal+Low9+zyhLXxt78ZuB9uCdYp
	 XetXLZ7tah3yTp+8cu/pa5hi5+QXkGp8Szm+GWxo4+Sxy3JF5yXh1kAGgx1HH8UqxejeY
	 dbepC/1OMFryMrpoB8GLXXFc31Pq/EwSxP19EXw5HJbJdNKQlFJ+XOypTDvI3z6zvRg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798548123;
	bh=VlmzlAEYZEZHoO2X+/5CQCq5d8bMWs0CoGAxjOgxfHY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kPqyax9JBNKy6kWKqT049JpyMXAkT8Jq/KGSSMy7ZI6kVfyytsGCi3CE8JDyTMJNk
	 QkD5+H8KY7TMX9hK5AOM63rECnutdJkOXmVKxaqWrgJ8AfBc8wih+V3KeWaKqmQgO9
	 kD7cVA/ffK5q9D/NTEfEbcHoPkWu2TqUxnCSfhYyNUb+xJBE7oVdV27gwCKh5lvO1X
	 QNIsDThc2kXYGSL50o2ci+LnnMRnUg45eaB4rtTI3N7j/wz0wjXzFMYo/AIaoMBWQq
	 4067r9HSC/+7kMBXrMB2wiTuhVVtwtNoDUvBr610tQg6DSLwVhdVC0SVSJFVzO1Kf+
	 csyRLdVCx8hAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D4EF940368;
	Tue, 29 Dec 2026 12:42:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DB7FC49E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:42:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C1B5C606C9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:42:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id woyABvMsVKDW for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 12:42:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BA0C1605FD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BA0C1605FD
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:42:01 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id C6C864E41B28
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:41:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 961F760772;
 Tue, 29 Dec 2026 12:41:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2D8FD11550051; Tue, 29 Dec 2026 13:41:57 +0100 (CET)
Date: Tue, 29 Dec 2026 13:41:57 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Francisco Gonzalez <gzmorell@gmail.com>
Message-ID: <azOqj2fx3tRxrI8z@windsurf>
References: <20261229110328.3920506-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229110328.3920506-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/gensio: security bump to
 version 3.0.6
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 12:03:27PM +0100, Yegor Yefremov wrote:
> https://github.com/cminyard/gensio/releases/tag/v3.0.5
> https://github.com/cminyard/gensio/releases/tag/v3.0.6
> 
> These releases fix 33 security issues, see
> https://github.com/cminyard/gensio/security/advisories
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Both applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
