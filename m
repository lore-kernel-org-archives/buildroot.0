Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC14606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NaqXnBw3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OFaCiNhF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2C91A60B21;
	Wed, 23 Dec 2026 21:26:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qkRG-6XCVMx9; Wed, 23 Dec 2026 21:26:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CF5E6608E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061166;
	b=oFnbhfm6hNK21J7+SI9NZ/Y8D8I5j0QwPaTDAK5z0DlGhBPus2nJh92VZBNTyBvSoP2k
	 REqer95w9Zh7jxJMv8YZHUK+5CMLxRvegLj54sFsXIjyWPXvmrt1GgSD7UKeQptCPpvqL
	 mCBTS+QKbTRXTdbkYqjVS0vjZ4Tulu12GsGU53/IUPuWItDjTH0b8cSPvR70mSnppo6BE
	 hGadi/7IMn+b3elHRNmGdhzv4rOsGN2+fl14KYzXkQKGhYLrTzDoWD2dEuI37wXftp4BG
	 C+0I0pJmd4InC9cMPIfKVS+3OYDqPCvEGzv8r7eqInaPySyRD8fGytIGwjjQfRtAUog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061166;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=DSdxZJpggSzWIvPi9IFjJOfaVymiuVa6XFW9il37NWY=;
	b=cS9tSMeIXxT2+Bc+rtD3EbNlVdM9VN3/fW6oV7SoEIxzy4W/omztxxQoDZS2PPYyYzFa
	 AXO7/bsnAdEmAWwyZdJaXU0k6Eox9y2t6CVCevuc6w891q/OlX4CRvBeaaDikSUfsU9Dc
	 5OFQ4sE3Wm0ZmE8KyVP27DkK/lfNqXBxVFbsZDs6ZVwJRwp5O+SfQm9tTZM20N9FVKG5O
	 s39Bpoo8byM/ixMPSW8KRKHgV2KVR8H8GQcnIGKssYpbtfZR8scKRcjNLMbND8NwQWZyv
	 F8H/l3jPVvxIUzra6RQfpTe8pJoOXbhKLowZDi7ce0Fl9Rc049NcypeS5crc8+nafcg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061166;
	bh=DSdxZJpggSzWIvPi9IFjJOfaVymiuVa6XFW9il37NWY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NaqXnBw3/hU1GZ1i0lkAWIHO6CpThIGxnhu6MrFBck81VgeTPT6KP4MzlkcTfgWE/
	 6kh8Npz0E38p73GGnhngOFUTjoi9OvZ0aKByOozfXwYbfgS19U1wETHNuG6DBlDyES
	 xbNKTJAXDGs3vi/7H1PD5o43aY4h4YyeCDf12+XHA0HR91WYHOcWrwvU2G5dYjdhwi
	 qH2On2D0q/spdfFRdJqNwX7s7wyR5fuxH6MPVRY1nKKIyP3npLryxkBVjkiY/4sYpU
	 DXfHNWUmj9X22inkbqnKZj/hF7RkvuoxQGUlODGKb961NRXvfBcRkoDMUsfAdhGlc0
	 tqdI6NFnwB+zA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF5E6608E0;
	Wed, 23 Dec 2026 21:26:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0643E2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ECCDD81013
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WC1wEjowNIGh for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E377A80F76
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OFaCiNhF
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E377A80F76
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:03 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTqTxSAPjFSE1gTqTxPhic; Wed, 23 Dec 2026 22:26:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061161; bh=dvshjAIDI+/lckutaMyYLYtBiwaziGWAxcY2YeemOi0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OFaCiNhFghRKdiJbE/GOUJff9kSEwR+oRDCGzLE2nbHFFJ2GT6D835TyDxb8YLQzF
 6qxaH03zG0qCMXi2HZoDW6eNFQtLTODTW9WN/ll/7PFHrvAN0ppUEXc5Dd1Tv7zTqq
 JrxAvBQjnAC1Lo7oLk4nkcURzeLzJnLRglcnb2SANG4dcqHak4BsIyJIGBTLTnMA7H
 n9Ln4xMMNDX8SzLwu7caZcJ5ab151KTw1GIbWZhqBiXi2EmJDagMrzC8EX1clr6v5x
 rwW1Ie/JXGFOK5QVTqWR4K9qX/2eKnewHnHzmQ5H30H1uoVriAqYlf7/PYMlBE0Sv/
 J+HIV5espIXbg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Steven J. Hill" <sjhill@realitydiluted.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261005223427.359874-3-sjhill@realitydiluted.com>
References: <20261005223427.359874-1-sjhill@realitydiluted.com>
 <20261005223427.359874-3-sjhill@realitydiluted.com>
Message-ID: <179806116133.1039469.18328765119103271571@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNcMLYTFfOXtTce7/ZkW4anQ9aSIEM5ikcspEk8bfO+ySthSZRsA2v7asuflmBg57ACZeLFm+mGlxDHjGdbijj4kj74kqmC7cZee8Ggaqut8AjpCrJG5
 /ejgfZtoHoCx9aP+wy596MedVLJMPwcUsDlxA44/cv3DmP2b/qzcxZUrEmn3O42HPZ7hiUVUtxO+60az/jHWFwUjbEVqzvRe36yUzZILlhsNDIMDW8C4NfFM
 TNdCEYtTAwSVlrfgyy/JZETV0iGMJCYbWfWp6zy0ZUo=
Subject: Re: [Buildroot] [PATCH 3/3] gcc-bare-metal: add directories for
 second stage GCC.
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Steven,

> +GCC_BARE_METAL_FINAL_VERSION = $(GCC_BARE_METAL_VERSION)
> +GCC_BARE_METAL_FINAL_SITE = $(GCC_BARE_METAL_SITE)

After applying all three patches on master 2c25aaddc4, make
host-gcc-bare-metal-final-source fails with "No rule to make target".
The parent gcc-bare-metal.mk does not include the new subdirectory
makefiles. Please wire them in when switching the dependencies in 1/3,
and check that the initial and final stages are registered in the right
order.

> +			$(HOST_GCC_BARE_METAL_INTIAL_INSTALL_OPTS) \

There is also a typo here. The variable defined above is
HOST_GCC_BARE_METAL_INITIAL_INSTALL_OPTS.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
