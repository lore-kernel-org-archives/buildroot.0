Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FF1606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BYGl69i5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D52DC40680;
	Fri, 25 Dec 2026 16:19:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aMX-00SjxlHf; Fri, 25 Dec 2026 16:19:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0C7D2406B8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798215571;
	b=tPcToTz/qkJ7Lca2iXYXrW/URPnsFyLBS+KKzt1ZySf0s3hKL1DzAmjTQsxeGUwBAXRD
	 nFXYsZHR/6xebW6/NkViIk6j1dnCbQMSI3KS9TbpFUuJRUjmGREp2RmTZe37YTJS6w93+
	 e8/MprHvYnic250Vju4cGbnt07lV+F4fnb4Xs0nJ+ACJAnC21PzGVbJdOpoYJ7KC+bKza
	 pA36hTmQ7e66fG/rx+sJzI71YEIESujaU1Gwcz4PkBQZMND8R7jGreF7Q36bMJLavMXdA
	 ckVVN493PXyoaUC1hFnuJLTYGD9Z6qWJQv5vTxF7Q07oaAo47swnMBp+EWCIkzhqnyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798215571;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=i28wHbuR7iV89pF4lF5so8cJId2ht3/bJFa58gV9U9I=;
	b=F7o5TuOhyDNVf/9zVkqtV5+rVIebqyg8kWj1+8Qi20qKs3mq/o3r4I6EZ+uKSexd9JTi
	 9UI7NB/mLPUMhsxynXdioed7O6PENyfT577JcOa0B/1mvxrMxcNfTQrpfdj6yF+L1s4J6
	 jZjRR4WhsVhBdsmrbuI14GiYYGi6Qq8bGIqWiF8JUEWJ4ulXunx0q1p3Nlsigiyj87lJu
	 v7FLV8F0L037UNwf/I0OD7SmJ4YK4Up3wmHc1N4lWRGztLZr749z3XdlNI2z0CdDSjGeH
	 jcOkylg5RtmrV2IT5Je/4912L0Vlj5IBW1F+kY5TitffhPiP4eB3ctfI3O3iKTg8Aag==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798215571;
	bh=i28wHbuR7iV89pF4lF5so8cJId2ht3/bJFa58gV9U9I=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BYGl69i54P0+5kjnj1AfRlohplijWDw0TCCJ/PCFYe7Qz7Qa0ASTlwZuK7xxAtnaI
	 f2Q3WqiQDrYCRH7OAQMbZcDRsUuxHsxMcJ56FKHDC3RZtRjFRkBnPnfkOoBpNm/zk1
	 S0BhXcVTAPS/QFiSvejGFfc5k70ViT/1Iza2o1j/zQsPNDvGxB2SHC3pu3VkOx50iP
	 J3Gv0aHXHp65tJ1PclF2XUmoD7/jQRQHxjQnzsio2/7IUTK14+6cM1QOp3Xx7PsHdN
	 CYudDgnzKDnGvW2X+B55LbFX6GjHhr9EEVXpfKlkiZyYNPtfgBFgH2sxx8QsPkI2rc
	 1vut36J74UI6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0C7D2406B8;
	Fri, 25 Dec 2026 16:19:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9065E2FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:19:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8E16180DAE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:19:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LCBZLu4JSrsT for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:19:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B3DE180DA8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B3DE180DA8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:19:27 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A08E9C0D635;
 Fri, 25 Dec 2026 16:19:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 76AD5602EC;
 Fri, 25 Dec 2026 16:19:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7621611550051; Fri, 25 Dec 2026 17:19:24 +0100 (CET)
Date: Fri, 25 Dec 2026 17:19:24 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay6XiVWrHMNsz1Qb@windsurf>
References: <179821459310.2182616.16868857570571122643.br-v2-4@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179821459310.2182616.16868857570571122643.br-v2-4@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] support/testing: add a host-sunxi-tools
 test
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

On Fri, Dec 25, 2026 at 05:03:13PM +0100, Giulio Benetti wrote:
> Use the host tools to convert a board description to script.bin and
> back, and check that sunxi-fexc produces the same binary on stdout.
> 
> Build a NAND image and check the page and spare area sizes. Also
> check that the tools reject a malformed section header and an
> unsupported ECC strength.
> 
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
