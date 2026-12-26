Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34B5606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DNqDECoN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 82DEF60606;
	Sat, 26 Dec 2026 15:37:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ivfGhCWfD2JY; Sat, 26 Dec 2026 15:37:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A1BAB605FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299451;
	b=eM6uylCpbeeb2zTEfZzpUi8Gv5P9xRsfZ/eP38b/Gwb1PnobPTgVnUKkJRJtXoSv+nKR
	 wbdhuufiazopIPD24JYobzIcskzEHPvXsIZ+ggdnqMhx4x6vG5i72OSXSrdmKDy6GG38s
	 k0uTdXHcTL+63C5FZe28RlG16AMo+ea3VEiJHe7damS+juU0zgNdL7qQs53hc/KmA1j9v
	 oyr1MN5eQ8OuGtmuJjotzoubVEZwaToxnyWCub7HdvPWoz0vL6phwHvQDiuz+ZMljYkyq
	 HWAg5YGGmBSbM8dWr9SjtgUloEIit68YJyMJq/dli0biqv6IrsM7371Jxlp0CQIQTVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299451;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=h3RN1jDMThsqS5291/NHwMG0qzjica2l4rko9SuHzEE=;
	b=MGZ6UMznFh1dvneocfZEICXcFqShlhR62hpnw/8DHaJX3pTqOULT8MCQwI1/1zieUxGL
	 auy2E7P6ML8BhsPCwP4aJWYDUF+rlxFb44+U4fSJ+qbFFjCte6BxefVjLlxalGmPOs//d
	 xkyS4BWcQwJM21qDoKzzh6ZMScV1j4XFp1i6403x3sFKTvQye04RLbKRdxf1J5X3Z2CE2
	 /f8eRBjph12LQCSykD9fmqqSCMhfSQ12ZavrVMPklr6rZ1J0RnsAyxWgAZDJ1FPkpEvR8
	 vnG+vYc0Hln704f+/GAXoxhCS90Ps5hC0kDp19Sk857+kJm3Uc4oOa9uNSEJtgjdiAw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299451;
	bh=h3RN1jDMThsqS5291/NHwMG0qzjica2l4rko9SuHzEE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DNqDECoNT/pg7/XtvCUFz1TF3fuASn6LgbGDz7PXft5LYut9bwgEw2WjLzWZzxW25
	 2sgyMkbBcH4a/bUP7TsuvVNGWdaPoFtfMOpOCtyo06s+2EtayxRDGsgdAG1Z8io+xe
	 Dc7kY+d8Vks9G7A589qqEActwAMEIhCkC3Aan0ROcDLranVz3wuJ/zXKF/+fZ5IWTW
	 c2XhObaPCF9RZe0pHqChBnxwZoWZI4ccDILwhXrUQ3gUsWoyX6v4EGtggPYqeIrpXj
	 UM1r1B84pbyK8KziPwqxOtxYpCfgxKelR+amIsY2VzLeIPK9dn+eIm/L8qy7SgnlSa
	 ydveA7rV2OdDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A1BAB605FA;
	Sat, 26 Dec 2026 15:37:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2CE7E22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:37:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1E26B605FA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:37:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7gqdqjZFv3zD for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:37:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D9B4B605D1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D9B4B605D1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:37:26 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 2CDCD4E41AD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:37:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EE8E0608A6;
 Sat, 26 Dec 2026 15:37:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3E0441155006C; Sat, 26 Dec 2026 16:37:24 +0100 (CET)
Date: Sat, 26 Dec 2026 16:37:23 +0100
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
Message-ID: <ay_fLV2cciLbTUId@windsurf>
References: <axQN8lA0Cme3Gytw@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axQN8lA0Cme3Gytw@waldemar-brodkorb.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/chawan: bump to version 0.5.4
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 02:13:22PM +0100, Waldemar Brodkorb via buildroot wrote:
> See the Changelogs here:
> https://chawan.net/news/chawan-0-5-3.html
> https://chawan.net/news/chawan-0-5-4.html
> 
> Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>

Applied to master, thanks!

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
