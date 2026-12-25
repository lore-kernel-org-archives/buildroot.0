Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684BE606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hR5a61yY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3AA0E4068B;
	Fri, 25 Dec 2026 16:43:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r7cHO_fQ3TfA; Fri, 25 Dec 2026 16:43:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4CC7240470
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798216992;
	b=FJ5Djog1EpswL1zi4QT8c5hAlTD5dBG58pYSKVKB+7PIdlSlxjYURldiHszQvOBFw5ym
	 FjiHbl97rgli7Aux/YeUDoPWEo6NZVBnuZOzh2corJdT0AwTVu2mYN4n3KHhvGzYuhrTr
	 E0/0qMlIfBvVhUmJ6ffGLouThA7uet5Yn5Vt2R6hBu6Ai5Gfp9deCj/1yWyNN+oFWTzkm
	 jFqh9hDhMlXdHSCLA/UcxS/4gThNY9MTtL7gEHL0TrjY1jcCWM4Q1epNDA8Fw9Uy1pdnl
	 OR6Ge7I+GQbGIsdtU7eJtohCWp6mgSbjHF72++yW3yNNvVvtJOX4ZBg70E8FkuzUKvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798216992;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8Lfd4K49ReBBUihiUIvOWQY4bP4dQaDCaglVu5RazPo=;
	b=NvU688kb7iSPA+J4KT6yDG6QQ1+GvePNRktyddc+UJ4jz3zotYYgSVHw38dOSndVHHb5
	 +sZesWE6xhR4EamdZ+DY2LHXEPzgyYsgzVldFAhVJi+/avEJrG5CEUkWYm/w+SH+/C0ns
	 FyUZblWOKKdtYb5W8Xos1nkCxgw6ZDxwIh/QQzP6zKvMd8SXD0htJevFqlyKmY58Kn/88
	 R1/FGWkTMRJ5CCRRZMeEKdNCo9OjZUtMAe8MnAljar2MY0g5F01p3ziG6vx9yVwAH9Eei
	 11u68VcZA/vp31czxCwMRmw5v5OINaTlGJhMEjTLJAjK/3jRr95SfV1UnA8pCoIU9Zw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798216992;
	bh=8Lfd4K49ReBBUihiUIvOWQY4bP4dQaDCaglVu5RazPo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hR5a61yYcb8G0zlA1Gg/iQoQo+vGWIxgGD24TWNcEj+UcRVXmcGcRUQKAQ5cIG+iD
	 0QdxvruJPZqieVQjYxGlHeTR10hlNjRhIgY0ZNwVsOCGeU4Mw5R7VeGGFJVMafYiAv
	 bt8pLT17//5H3Ekt3Bw24p/EWX0gILaGzGoduCfbmaX+6+mv2Mv2w1fw0qZaP4b2u/
	 J8lk9d668AjT851qhOrAKDx+WHYrdxl+gMivRD4zcB4srVxi63Q9YNoo00CTveDgr1
	 nN8YEY38LCkzrj90NSFKlO917/Jy0cGA6wTr4CoRf5ACeScKewVocs6yYpmRRBPhZT
	 QhM4zhYIA6l4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4CC7240470;
	Fri, 25 Dec 2026 16:43:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 06FDB6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:43:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ED15F403F6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:43:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lMEhzaUbF81p for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:43:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F26A7403EA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F26A7403EA
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:43:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id AA441C0D635
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:43:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 806BB602EC;
 Fri, 25 Dec 2026 16:43:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6F34911550051; Fri, 25 Dec 2026 17:43:06 +0100 (CET)
Date: Fri, 25 Dec 2026 17:43:05 +0100
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay6c8pUAGcFfKWKT@windsurf>
References: <20261225134947.64959-1-pepe.schlehofer@gmail.com>
 <ay54LltlWr7ngBC5@windsurf>
 <20261225153222.94974-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225153222.94974-1-pepe.schlehofer@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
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
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 04:32:22PM +0100, Josef Schlehofer wrote:

> You are right that it would be better to fix fakeroot. So, for now, this
> can be dropped. I opened a merge request for fakeroot:
> https://salsa.debian.org/clint/fakeroot/-/merge_requests/42

Thanks. I think we can accept the patch in package/fakeroot/, as it
was submitted upstream (and is reasonably small).

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
