Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9C0606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 20:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bX87kFuh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB91581E66;
	Tue,  1 Dec 2026 20:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JjAEgWBYtNVA; Tue,  1 Dec 2026 20:11:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4CF8381DFB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796155879;
	b=Z1uPMAvCOCakvz9UDea1u6oMlBFOlE7aeqEEBo4JP+Hg16n2sv+uTXaYh35bEbvYRekd
	 94pX1DE+5yqNRmLVcDUVHAYPxHSLDzkIB4xpL/Y6OrYP3t97m+QUgTZ/bAQx/S09/brlN
	 1gwr+aUQG+9/L4kbfzwBQhmXaEnDKj7RO5xDzXWmW/fD7umEfWNlP9riPn3b4vxHX1XDb
	 s6IWrEgGi+FZlUSganJ0mJDBSCG4fyZK35mFMhcWvHYGsqptfXPHOodPnMHIKg8Hvb+os
	 IoL7GJxnrroUViN12dGdbMmNfrNVD0TztKTInGV+ScTbeRrUBECC/ZWq4W43vUI0xAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796155879;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=sXpBbbawB2gX72qFIqVDMB9+NC7R5AxWj2XF0+bjIes=;
	b=eZvQSWVpjQcBblP69VfkC+jhmYv1kGmJOCqUJS5Muy470Ymodz/Kj6r9tYx/NRwnERY3
	 V+ViKoGg0FK4xJ1mciWUiirH+BdB3+04zo6dxLANXYUmK+6rIYK1WzLtHhkM5JBk8DZFe
	 AVfFSSnv2YPsKGIwDdbnuqDLRDSi0THg0cbN0vRVP0sdrsum19lrjK+jaCYUPNS2C4Ggv
	 6mpoBDPQj8yTbvhmPZ50futlVBe0qybqRSxotNZb8dTELPb36r/Jxhyyt2G7sem2ZyTRv
	 DNYkyaveXR3TJAEw2nEmjEa26b+W+HLv9jIIMHDKQhtVNiHC9izoy3ZJ4+nXL0BTCLQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796155879;
	bh=sXpBbbawB2gX72qFIqVDMB9+NC7R5AxWj2XF0+bjIes=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bX87kFuh4oSguF13KdiccmKDGLeFJS6QIsO3rJv0wfkhih9zrTHPy4otj19JzSy9k
	 pwp5cotKhoywHrS/KjRMv5/qCai8o3SDfo93XbmxDQlvGq2l08DXx4YZu2pgD1Huui
	 UrhDp5kEJ6RKxRL9JaewNQIZeGcTLp5qAuUd7qeOIOo+1NFomd6sLTihnLfjMEzete
	 //1zsbHY8UU7K5SQM3RCbeVShhVltpv58ckbgBtRJuKEJOSYfY2Tu9pO912fFn8sPp
	 zbRM7QKzUK9ARzc9cyOJx12fb2Xu/CCmGIG53LMIULR31SlpDcKsC12i5qoX+A0Y3Q
	 DkujqGbfp89tw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4CF8381DFB;
	Tue,  1 Dec 2026 20:11:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E1433B8
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:11:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3B5BB40668
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:11:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HlFMcmnEXhod for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 20:11:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6423140507
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6423140507
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:11:14 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 18A332C85298;
 Tue, 01 Dec 2026 21:11:13 +0100 (CET)
Message-ID: <45bba4a2-e634-4e59-9771-4ba3bfde3ec1@bubu1.eu>
Date: Tue, 1 Dec 2026 21:11:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>
References: <20261201161501.2150863-1-fiona.klute@gmx.de>
Content-Language: en-US
In-Reply-To: <20261201161501.2150863-1-fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH v3 1/4] package/dracut: security bump to
 version 113
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 17:14, Fiona Klute wrote:
> From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
> 
> This release contains security fixes (mostly sanitizing, safely
> loading, or otherwise validating various values), as well as fixes for
> cross-building an initrd. Most helper tools are now installed to
> bindir (for Buildroot: $(HOST_DIR)/bin), so host tools can be used
> automatically. Busybox is now supported as an alternative to coreutils
> and bash. Please see the upstream release notes for all changes [1].
> 
> Remove the merged-usr workaround, fixed upstream [2].
> 
> The dracutbasedir variable is automatically derived from the install
> location now [3], and dracut-install is searched in PATH [4]. With
> that overriding dracutbasedir and DRACUT_INSTALL is no longer
> necessary.
> 
> [1] https://github.com/dracut-ng/dracut/releases/tag/113
> [2] https://github.com/dracut-ng/dracut/pull/2619
> [3] https://github.com/dracut-ng/dracut/commit/d076dfc495ef872e3fab866e82c80ee5eb1864ea
> [4] https://github.com/dracut-ng/dracut/commit/922657c583f7909f1223cf69024d4c75cbd98946
> 
> Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
> ---
> While the release contains security fixes, it's questionable if the
> relevant code could be reached with the existing cross-sysroot issues.


Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
