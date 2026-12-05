Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927E5606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 12:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SkIpCtAE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 63DF040A42;
	Sat,  5 Dec 2026 12:11:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4a4oR1g-7SH2; Sat,  5 Dec 2026 12:11:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9BB3840A2D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796472673;
	b=TrtsOiODc4boefjKWg4DGZw+tyV3tj5PfYaJv4La+G3pZpPWv9NKnAn3eoEZZS2+a2FR
	 Lk6akCXLNf1AgiYWF43hWVU1EHEA0o+2Rm05rQt9fPgDH95WwZ8bg91hkKYfzvYx8phQu
	 Q3dJ3nc+mV9zqnILIIygjptUo4NG1j5W1SGlIlFzh/ZGhdVtrdhJHYCVbqcQT73dyogjk
	 p5ScEtR96jxvkxaLwGBi/eEaW32qe2OcENxtu7QuSm/TOUdwf15R/QqQNPeRtmBUvyxnq
	 +eljAUMS0zXuq3dd1VZE7xFjLfUFEGOAhxhWtTxgzg1pDrdWjqweIkMn98d3nqRr9Tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796472673;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=qWm3/txwbk05nuIrU0Nphq52KbbGcBvVcpj1tdg3Bps=;
	b=o4ad53IzHg3irgn2lxJuiwfaNZtI27QrSr1M1xUVNQMQ3G0oPTDUQ/ziNA/VNLQxCGqk
	 F6avKZ951n2ppFO+h50WhOgNyXVGTHjZEgJHkMS4N3FmsJipmBeNlZ5J6oKcZUwdeLOlq
	 IjgBGR2wK80rzwxhnUiXyNj7i4gwqyo7I4dsKzYmkonfDy9mrzRoKYxKaWbsfoivieRuP
	 1gZmQoOEie97EPDEA0XFM2UAUT7G4pvMlw4J+nl0Bzk7K57iHhJHjHHeCWEbrZ86viV3g
	 eOUEXtdnGL6Qc1MGwQu87nIJETyUf1kYLtRrL3/eDcTiFVGzSKGzZ67XnKxbc/ssw7g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796472673;
	bh=qWm3/txwbk05nuIrU0Nphq52KbbGcBvVcpj1tdg3Bps=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SkIpCtAEO0VDAk8P9a1aAD5S1OtQ5Y9q+ml6vRkB8n9TL8pdhA8ggIj0sQI8JrtM+
	 w2GbdvlyQJfBAcqLKCqTxJ4Y2eitFbqfB9TmRmH8fKL3IxuVgonVskexbSERN0cPkr
	 0YgVKJmVM1kPqt3bnTVjJVB0d/Ksn1qkJc1ggDrJTcmKimaj0EiPyKdDCncw2Lebgd
	 MauOk2mAmyG3syol2glPu85S/6B7eskEREedWORbobSB0q7KSm5YQE4lcniurAxv5S
	 zZ/CsvUEjr2uizJOFF4SbsTLeSJ70YTA4U8KtGrZuId3PIPMi3iWPaZZqU97Yeqj4H
	 oTHOfbRG60fLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9BB3840A2D;
	Sat,  5 Dec 2026 12:11:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E2220325
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:11:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C876740A2D
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:11:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VvNGw5L13_tb for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 12:11:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D4E5C409DB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D4E5C409DB
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:11:11 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 52FFD2003BE;
 Sat,  5 Dec 2026 13:11:06 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 13:11:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 13:11:06 +0100
To: Peter Korsgaard <peter@korsgaard.com>
Cc: buildroot@buildroot.org, Fabrice Fontaine <fontaine.fabrice@gmail.com>,
 Thomas Perale <thomas.perale@mind.be>
In-Reply-To: <20261205104646.2761238-1-peter@korsgaard.com>
References: <20261205104646.2761238-1-peter@korsgaard.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <085b5af1cf866addd90363300cd3d7b4@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/haproxy: bump version to 3.4.9
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 05/12/2026 11:46, Peter Korsgaard wrote:
> Bugfix release:
> https://www.mail-archive.com/haproxy@formilux.org/msg47832.html
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
