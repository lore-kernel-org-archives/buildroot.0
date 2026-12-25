Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D92606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 20:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W6BtZXQe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 866C040549;
	Fri, 25 Dec 2026 20:33:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ead8n2OSHRy9; Fri, 25 Dec 2026 20:33:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2F07A40450
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798230809;
	b=Rc7KDSVh/I0T1pR+jdFUeVIo2IYMAtDcS5QCDCgJcnbitcFMi3HkBINU/tVjgSjtvBQT
	 cUfsNFXqhe6iVTRhZAkJ/QqQ7K7vA1uEuWFc2Pl58GjgNhTtCfFCZ2dZRqmW29TY1lVs/
	 PFYsflUNTHXT+J2b8SKywEN3hp68Ie2hAigFzYE6H3uKjJ+yFET+Xsa1d0eLxQeitv2pX
	 f+/MnLXcm/aYnOwGUqtbRUia+ukHBZ6KBy3UfBX5EJIP5ZjIXJsKdZieDliWPkl1R2fdQ
	 N+zB7ouUb6z7f471THGRNYJ1crsXWOjWjcu/ArwiveEFD9oR2QbMjqFyPXzKboaRB9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798230809;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=r+g75+G1vV2LKNLCVbbF8fKYos2E135JZxvJBCZE7Jg=;
	b=eZRM8OqaoJY7Za8tvJFealwvfoSPF+bIxsIaEzIX4XCkwEngyIe5kNtNe8+3OqiX/fr8
	 ZTyc13GQBQ5tM4EA5rHdwEn9q7fV5S+obsLAn43OOMBt43HkfCVaNXEabY9l88gJw3cjX
	 BbTqGjVnZH94PTAtpeQ4SxTFIELotGe6IGfQ1Oe3xUDSLibSpha0O90DesLwRUyMYAkDY
	 mQbf9SCelYGNPtbu4oloytB5nbl6n1RcL6Zm6VJoTKLfdzWPRZUQC+1PwW6jAjgqQWBlB
	 ZCq8OCffrFDOIEB0pF2/tW3TbAY+eZA7QBX5u7XKFqGcpCIEODTVxtw6jJdAUszkmHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798230809;
	bh=r+g75+G1vV2LKNLCVbbF8fKYos2E135JZxvJBCZE7Jg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=W6BtZXQenU/nmkQQdvOVslqg0lrBboFfKX2fj07UoRsiHmohIyg0cqEMqD0icATO7
	 YHoGjh/yw7hYNDRo1DuoXJj42ahTcgdnEcNLAX7sKi/lwWRZDAItBVC8p+dt7CRJwe
	 el6hPPqKAwQ9gEPFl3Tvk8CEWGW0euP63f7UMMmaka8ibCl9+ZPvbX1+tMptXfTSEX
	 BXVzvBMu0Q9yWMETECXFgvMN/8RQsJfL4ebf4tRosrFFby2cWpy89e8alXGEH6u7Zq
	 QaX+y1x2Sfj/RdB7qb61TOYAP72bXAqp4U2vbnfOJFgqvBRoB5T30mK4acspjYUAXo
	 TGcE9eOwJO93w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F07A40450;
	Fri, 25 Dec 2026 20:33:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 80F3E22B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:33:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 724C180AE3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:33:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 05tjXQS8_j7P for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 20:33:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EF68080A48
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EF68080A48
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:33:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 43D71C0D63A;
 Fri, 25 Dec 2026 20:33:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 02D32602EC;
 Fri, 25 Dec 2026 20:33:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7771111550051; Fri, 25 Dec 2026 21:33:20 +0100 (CET)
Date: Fri, 25 Dec 2026 21:33:20 +0100
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ay7SWZ0kkwZo_gmm@windsurf>
References: <20260219165039.546136-1-chakrabortyshubham66@gmail.com>
 <20261223045411.132432-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223045411.132432-1-chakrabortyshubham66@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3] package/obstack-standalone: new package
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 10:24:10AM +0530, Shubham Chakraborty wrote:
> Added obstack-standalone 1.2.3 (void-linux/musl-obstack), which
> provides the GNU obstack memory allocation interface for C libraries
> that do not have it (such as musl and uClibc-ng). glibc already
> provides obstack natively.
> 
> obstack.c and obstack.h carry GNU C Library LGPL-2.1+ headers, while
> the top-level COPYING file specifies GPL-2.0+ (obstack_printf.c has
> no license header of its own). Included COPYING, obstack.c, and
> obstack.h in OBSTACK_STANDALONE_LICENSE_FILES and their hashes in
> obstack-standalone.hash.

Probably not needed to mention LGPL then, the whole thing is GPL-2.0+
licensed.

Bigger question: why do you need this package? Most likely you don't
need obstack itself. Are you adding this as a dependency for another
upcoming package?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
