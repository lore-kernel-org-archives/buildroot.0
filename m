Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD7A606A327
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 13:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eUHeDMqy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0302A4052E;
	Sat, 26 Dec 2026 13:59:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xgruyr5XJGtt; Sat, 26 Dec 2026 13:59:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 248DB404EB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293583;
	b=jOkx99X4GDok2XvWsKYNWOvDS557vzGU/FnKAprraMQX+YYVnd+gHL/5hG2yL355QnJY
	 lLRZ6BqfPPEt5gqy40aHLeGBBYTwqds/BKvL9AI63m6r30nIvrPCOr40kaSESWnliz1sX
	 ElqezuNL9R/EodL3bViK+uIUu11wmWVHrJtyMSfYTpGMErsm1ba1eASR7N87KvFZP0E2C
	 rb+XrKbkkVl81mwqbUb+QgWc+VLnvWbQ+1RWSql4UIHGUfGWklFJ1wg3Fco1w69ZVXoTy
	 AdVDvydBBFhQ65t4FuXr29qqvWFqbcexjonOcmhAuXXvT1i1BBwmxhy/CutEcTEOnXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293583;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Mo8OFfc31dE1inbfXSVATv31KEUV6jnvZW0cwysfeKs=;
	b=PtCXkZBZz2PuMKhKCRBY0dz5Q0SKBVOcwOxrbuY/bV2nPoTkBws8MAR9y0/UJRy9LjRO
	 6dSoSp3rWjta+arxEEeVQTelig7XjPD7QlcACdBjDO+uoKKMuy5j3f/PgE26sugrFcm5M
	 Rybu/sUyDNfsHWJVHoMC1zQC926XBnc3NCI5HupYF2OHZyM4Fm5bprnB9HAGCc3wu3bw3
	 DJKFDZXvGxb4k1UjSweaJYRbhV3uxbQNqn8JB1dwaaNATyK59pizu46+QyS1xwdRIWt3c
	 zWAeFZ5wPJ5jZ3zgt7OZYK1GG+ghaE8VKOTwz4Wo85XjmVPow1duOx2fH0Mkl+pDmBQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293583;
	bh=Mo8OFfc31dE1inbfXSVATv31KEUV6jnvZW0cwysfeKs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=eUHeDMqyhN4EzUcwCRXydAxz+Z2zm+zdIZGZKZKXsBGM4ugiRGDW9Tm/mQ9bLXQpF
	 1UgA+8ncx13O18PehQf/E/gQXWxFZbKI3A5IHt1YiDz8182URgIPizSl67W7VTNC9y
	 FA8hj6MsI8KRWzu+u3ZD2xQZKUBqirEF9Zkh8zILySg+ezZLv1w8+2Rh940bdYC4a/
	 ohIJTno5kUE6uDUPy/gsOrR1kdgclGPp3O0kHZFioTizDiVMzjCeFtwPtCjrTWvJ+6
	 9y5NXDBVNFWYCYtVMrAnfI2IHH4zi1BkzvI0VGvAPk/iGgnh5OrC8RWI72KnvvqIOo
	 8oOCRv2ynqAOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 248DB404EB;
	Sat, 26 Dec 2026 13:59:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 07944D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:59:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E2A79404EB
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:59:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E7-lJzkX14ZL for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 13:59:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 17465404E8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 17465404E8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:59:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id F3C051A1C3F;
 Sat, 26 Dec 2026 13:59:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C8A66608A6;
 Sat, 26 Dec 2026 13:59:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A139011550051; Sat, 26 Dec 2026 14:59:37 +0100 (CET)
Date: Sat, 26 Dec 2026 14:59:36 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Damien Le Moal <dlemoal@kernel.org>, 
 Kanak Shilledar <kanak.shilledar@axis.com>
Message-ID: <ay_IOFNiV0j1gGMO@windsurf>
References: <20261102152258.1948796-1-angelo.compagnucci@gmail.com>
 <20261226113637.2904687-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226113637.2904687-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 1/3] configs/sipeed_lichee_rv*: use
 mainline Linux 6.18.60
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

On Sat, Dec 26, 2026 at 12:36:34PM +0100, Angelo Compagnucci wrote:
> The D1 support is now in mainline, so use that instead, as done in the
> nezha defconfig.
> 
> The linux configuration, shared by both boards, is based on the riscv
> defconfig, reduced to what the boards need. The options for the dock
> microphone are in the linux fragment of the dock.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> Reviewed-by: Kanak Shilledar <kanak.shilledar@axis.com> # v2
> Tested-by: Kanak Shilledar <kanak.shilledar@axis.com> # v2

Applied to master, thanks! Probably would have been good to pay
directly to 7.3 LTS, but fair enough :)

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
