Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3844606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 01:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jR+nK3zE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F5444062A;
	Tue, 15 Dec 2026 01:20:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r_SthwOC7vd3; Tue, 15 Dec 2026 01:20:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CF6A340623
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797297640;
	b=Ld5VipLDmc0RpcFmp9W8XLPi8Kqa/D1OsU1UbdQcTbSuIP1JmtzE3jKartpgu6+0Ca/m
	 oA2aT2pHMjwZkyesnqxPhqCaVAk+MooiCQH3XTndFA++Ir1wTjgDcvfyr20sr2Dw5fvc9
	 5ockBRvt+BIVDmgNeD0nGk70TA2ZCje7qbX7XZ9E2r1XQMMFTZ2qlZEgFkYoLZEXsD2t3
	 1PFO6GuvjZXvB8iKPDyIAtJ28wtNwCDmcJrvC8YCDxbXYS9ScIIzzOxa7oGkLb8brJGCh
	 INoiKlYvEEnNMRUvxulN7hBKbQ/Uf8yESx+OQ6UFq05g1pKu1OrFhCs/CeGg+nKCQYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Transfer-Encoding:
	 Content-Type:Errors-To:Sender;
	bh=cpvHJD1USRb6QifqrIhLTGO5BSwJZI9xYLm8Mz81JbM=;
	b=J9/K38O2RvbwgZbsQa/L16xi/HDQn31xnqa0Rc7gD1WBH+uKCIcSVCil+oAKTJMM1x+p
	 FDP2+hOVHe9jE51IHAzqLoUZHLwQc1NMXqgKe7ChlLIwtt7JBJYUR4x/oh1/wkIe2ccbi
	 r07aVBJPKCNZNbxmKosNxESMBzbj+3DwNJL3MCTLeko/5uzMUeF76Y+DYar+M9Mo+BmTs
	 YAdgJlP+kfFsohgchBufw5ReojtF5zBS1Hi3h0cgx8J5REwBWiqEMd0v3+JWtiw58OokB
	 NwtZP6UYwxLnzitg6GqfOOWegPnJayTfuD47asjGAnobuVHPINmNDf+kT9vS984hfyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797297640;
	bh=cpvHJD1USRb6QifqrIhLTGO5BSwJZI9xYLm8Mz81JbM=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=jR+nK3zEA76XgxGXKc10TXlo76iBuXCB3dCAn0wiVV4mdixGxSPfQRYUvDbSrJQjp
	 VDqUAkAC+/xzHoEyd9FZb/xmbcPBRSifaZTDRQ89FdYtopuDXKSDsz5K8Z9M907pe+
	 I80eJseX2OZnqpOedVycWjlT/ZKEptFjr6MRK/FE08GIgHu5/Zc1AvUCDmkasQj18K
	 oFne8niQNcgFt6Y3O5393uhARuSTHOjhYpoptnlFFfrVhK951NkB5fMs5uUOHnH86a
	 c3UX00B/EIdJFIoodzqUfiLcGfNFpM8ikLPVJ29KJbBGWq534TLTsygc275mPpXBrn
	 WqVm59+cUItHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CF6A340623;
	Tue, 15 Dec 2026 01:20:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DB08ED3
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 01:20:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CC72980D07
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 01:20:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QXAlbztrWkda for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 01:20:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EE6D480D02
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EE6D480D02
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 01:20:36 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id B8F4B2C8237B;
 Tue, 15 Dec 2026 02:20:33 +0100 (CET)
Message-ID: <000889c6-8e4d-41b6-9b1c-eb2d4369ebcc@bubu1.eu>
Date: Tue, 15 Dec 2026 02:20:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
References: <20261214234855.3055562-1-fiona.klute@gmx.de>
Content-Language: en-US
In-Reply-To: <20261214234855.3055562-1-fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/python-distlib: add dependency
 on host-python-wheel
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
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 00:48, Fiona Klute wrote:
> Until commit 13b242fdaf777fb85fc3bf10ee77007816954705
> ("package/python-setuptools: remove obsolete wheel dependency")
> host-python-wheel was pulled in by host-python-setuptools. While
> setuptools no longer depends on wheel, distlib still does and fails to
> build. Fix by declaring the dependency.
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
> ---
Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
