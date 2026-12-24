Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C39606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MgTkKXuA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=a13CEQ+j
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1676680F75;
	Thu, 24 Dec 2026 14:05:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GRoHaBC9kIzb; Thu, 24 Dec 2026 14:05:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3FD2580F69
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121100;
	b=siLYWgyA/kJc8fmBUcw8yyfTM4RrNGR0KiAwduoqw5++sG/CrJenya0qyqqtQISVgkPr
	 ML6rLBmncWTlTqtmqTlQmBb2IH+0iqSCcSOwuznekVGjvPBXElWnx2aowUnF6qukzAqQB
	 BGafquhw9KZSCXi/hWVZgjSr7gDE4BLmTEEeCcLyg/S12SRfoFWWVrZZ9ucYBnwyz9emK
	 rb8x1rCtQSpGfcTMpG1xNexqRLdkkBPU81PBvDYcPKHDxo5f2wdnUYrv+tRPcxikthwAG
	 IingRN5UstDhlwy7yo5+TbV0en3Tkd6HodNQ8qB4P3t6iaM58PczPGEN/xpNA7x+HzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121100;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ngJ22om02erBzynf2K/EqPqZW94ZKqd6OPnQjy8SyfQ=;
	b=Jkr7s+ClMOWxPYGve9cVnfSH5RSCBDnesmfiQMCPFDPAhEYOC/eq9wuFlAQ6ZWCR4DP+
	 4QkNR0qK4M0PJYnsMZ9I0Fw2JCiMX3Dx7T08tQ2kRsmV4vLBI+UFD27bKqwYKn6iZEPX9
	 YAVQhhNodHEVxoj0XJNvmYjBjs57eSks2rPaYrrReEG/ktddLzGfkd0EqcsfakS+Wr4E7
	 jfi+oQ7FDBxvF2EQJGw3wvq4rQTrCY65VEvLcbk3c/yQiAiY9WtVumBAfXdmmVA+zQO6G
	 mYa8b7+UYMJ8RGFI5VFF9Fxv6bjdVkSOnwDyjJskT8uGDiipQEHApxVrdZwW+Th6/Aw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121100;
	bh=ngJ22om02erBzynf2K/EqPqZW94ZKqd6OPnQjy8SyfQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MgTkKXuA7FzWWM/pkjbueC6j0suvCbo4GIoj5kYZxxsFjgO631puYgntVJ3G398z8
	 v9wXcqdoH9P6I2kqb3y+TUEFAk5O2NPNHi3xJZlQziybujaZLufOc0Nd9LJJDfoXd7
	 a8mIUmE7/wHZgEOiI1U/Aq3QKmNerhyye0ErVyzFLhbq0uzDyE4M8Skonz2RhcU7oJ
	 PoU/e8D6xj+gm7NYLCxj5oIerbcx0Goyqk1aos7DukUxcl5nHx8mIibYQ5Un5SywVO
	 jRM15S8Hz9qIfqtpUQDnroWkZigfGMVeOQhrgbirRiTDd6X+90wisSIx3VgzHMIhwu
	 BeKZX6CNkJXYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3FD2580F69;
	Thu, 24 Dec 2026 14:05:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C0F9C3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A69E960833
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zdByW-azAh5B for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B13686083B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=a13CEQ+j
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B13686083B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:56 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjR9xOpJQiOfWgjRAxA8rw; Thu, 24 Dec 2026 15:04:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121096; bh=5jcd4zt8ni9rh9fUDQZlL9pX5QtksDMrMhhjtwV8dJM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=a13CEQ+jQibx9y5i3VLZaWSAW+PSpdja89UMq/s2fTc5wdkuXLRCJY0+78xcwGzzG
 PV5aA8NziVZFTExv7EImiJ3eCMoHnbrgx6gBHsPPys6zfvvjLCg5YX0VhLQWxWJPFI
 1WfBorVPe8Rw3Ruturk4YyNOYjMBrNvYye35P1STuYVAE6tzlceNoB873+JjcWTB+T
 dNQagwF7jctWNex9LXPL1xJMe9EPuSPBkRno04e27iV0TUlRS8XfQmq2wkGkvnWMLg
 gG6dYkxECkyo9u55jXOXWp5wwLBA5dF48XMmi7XD3WG2nleqTHKkdKr4K0lzb7Nt1F
 BpNZMiqCTn3Rg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261024191920.2149450-3-james.hilliard1@gmail.com>
References: <20261024191920.2149450-1-james.hilliard1@gmail.com>
 <20261024191920.2149450-3-james.hilliard1@gmail.com>
Message-ID: <179812109632.3799525.8441619375032312631@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJrBeG6XeDhYqkigrjWMYksUfLasjl9+OUCLNn0Gbh88lNjLoQXaF4326oPgqa+9Kdf0TJtBkaSPzGFcWZdVnYgnQqCc9v1U9YnIajdDusKU18XX70Za
 OyEB/pm8ghlpUpWI+DlE/aGO+T2Gog5A3ONcex0nQZyJ7qdQjCWOrw86TPAE4S7BH1BswrXvGUkXsyehwpeB0UDf4NIyduZayhI//Z+kIcTbugPqBG2PU0fM
 LKjYL/raBNAaHJ5X3ZXiTBOasH3m28tsjDe4RUCgCDQ=
Subject: Re: [Buildroot] [PATCH 3/3] package/python-mypy: bump to version
 2.4.0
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

> +	select BR2_PACKAGE_PYTHON_AST_SERIALIZE # runtime

I checked the 2.4.0 metadata against master. ast-serialize 0.13.1
satisfies the >=0.11.2,<1.0.0 constraint and librt 0.17.0 satisfies
>=0.16.0. Selecting target and host mypy enabled both SQLite options.

> +PYTHON_MYPY_LICENSE_FILES = LICENSE mypy/typeshed/LICENSE

python-mypy-legal-info verified LICENSE and mypy/typeshed/LICENSE. I
also built host-python-mypy. With its default cache, mypy accepted an
integer assignment, rejected a string assigned to an int and produced
SQLite cache files. I tested the host checker only.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
