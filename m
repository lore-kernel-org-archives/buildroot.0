Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DA8606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ooWjPx9F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 121EC808AE;
	Sat, 26 Dec 2026 22:57:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TIXHFXqdb9Jr; Sat, 26 Dec 2026 22:57:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3CF51808C4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798325843;
	b=VRX+44keYEP+YZEq//UY/h3HRaCAXSf5F9YrHfnjECJ13uPugSzdq3bqd3t38bK5DtXM
	 i+049d2mtlAtZVdvHi1PMbcDZ+CkDbfNCzBVhNoNgo6CAS+dSiK674Jrstkj79Hs5yRlJ
	 FF5eDACo56q4N4bfH7qwEE2mwGaDsScKKY0EALT5kYqso96VNMGG6sUWDesibh2XWobpM
	 KY8c6aC/G7RnvyvdU8k94kL6s5PEceA0jvCblSbNtOlnJrwhUj7jIg+YKdhfJuKECXfVw
	 kHuQfrVsDtXmRy029nM7fLQ12Ju4Dxpg2Smw8Z7edenbOYfkFUKMLrHEWazVxT03WlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798325843;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=zDegPmQtU1kzkNqUayHLJo2/YgezK6kO+9vhoXru938=;
	b=ExC1r3KwsTIUYkB4yTScN+4AEMNDGHS4P2LZnKsQ13ah68W2pG7z6S2jN7rhNn0AOReC
	 dUcN8qNDpOObvMazqSkghDPjr/lEGPgftzdicNbYGDbzZiR53XrDLTJwak+kEnwXnsGXs
	 ts3W2dhc/30TE/FJKkkD4E+ShEatTKrAGUk27ZoUKK6YpUHqp9fSU4UGZIAUiv/fiGo2F
	 FDh0NND0zelwXV1H5auSk5b5cuZgV/GSLsTyusYhnLjZwNk7lWx1b0102AZBwsIW/bnxw
	 Ku/Aq2xtkMgHuGU1wXj9Bz6wLWuJ7RPd7AzDH5x07mhLp9g23HHCx1fZy+OvGnxY/DA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798325843;
	bh=zDegPmQtU1kzkNqUayHLJo2/YgezK6kO+9vhoXru938=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ooWjPx9Fszx1BZQ4jLGcitBKCx71xZeS+zI1hB7bhO4q2tJF2QC1Mm/nTkGSkCQK8
	 aCfgQn2HPneeiivaxhSVk+cY+4KuGMp18YTV+QNHp5yYVZ7AXXHJ8/ZOmk4oWAD92n
	 ydTdIYt6mII743XTlmPjYe+/+dlXyUDt/PHCFe8WmNy50EP5D+sq9r7mMn5CISv3VB
	 3srIoYS7/z+UgjRC4T2rXV47vrFofdk6oVRUJaiuWVNuOYNqKSI7xgR1pYkQ0CN7O+
	 +4PtmULYnKgt8d6RkMWBvopb8wyrgkI6IdVYY9TGskzALEICaOQji+nCV7CnkcCHPt
	 fLWWsevaHG1ng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3CF51808C4;
	Sat, 26 Dec 2026 22:57:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C0032F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:57:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 11FC060600
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:57:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eaKaERcEGyiV for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:57:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4403E60635
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4403E60635
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:57:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 6F8DB1A1C4F;
 Sat, 26 Dec 2026 22:57:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 449A1608A6;
 Sat, 26 Dec 2026 22:57:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DF8B111550051; Sat, 26 Dec 2026 23:57:17 +0100 (CET)
Date: Sat, 26 Dec 2026 23:57:17 +0100
To: Michael Walle <mwalle@kernel.org>
Cc: buildroot@buildroot.org, Gary Bisson <bisson.gary@gmail.com>, 
 Refik Tuzakli <tuzakli.refik@gmail.com>, Arnout Vandecappelle <arnout@rnout.be>
Message-ID: <azBGSbzeM6l8Ht8O@windsurf>
References: <20261211133936.3760767-1-mwalle@kernel.org>
 <20261211133936.3760767-3-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211133936.3760767-3-mwalle@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v1 2/9] .mailmap: add entry for Michael Walle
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

On Fri, Dec 11, 2026 at 02:39:25PM +0100, Michael Walle via buildroot wrote:
> Map my old email address to the new one.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>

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
