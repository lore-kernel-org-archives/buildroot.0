Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5963606A689
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SeVuyj6A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KXYl7WHQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8512E40B43;
	Wed, 23 Dec 2026 08:56:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uyftHWv80tcv; Wed, 23 Dec 2026 08:56:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 99B1D40B1B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016161;
	b=isSIcDaIcQn4aHzRqQlk2JJzDlJbPyDbLtSmFURx4BAGBR4hsU2S0zhW2YjF8mBspPVm
	 +pT8ad5U3EsHrg3sixh+WydLWy/1Z/VP2/TxzkYbj8F9W7UD1L1X0MnXRT8oefYEFHVWe
	 SZO8cH1E9ExNlGqeXJRKOTxGnaN/iZfwg6aRhbwh+cZk/X2s9orjTThVFIFidWGbhue/5
	 dXC7HuW+akG6/+JkEhYq1ZmCsQ5LAGZ2d5cq0u07f/uvHdFe9EctLR80g7OcQDHPcjktd
	 K5fycMmUI2vSr/tF+TGzs7tkWVW4MojMZDQdKhrNlPXjAaIrc0vXSXVO4RDs4qvkrlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016161;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TA8wtcXhhbDolB4RSrxOe+fE/YrJuJy/cZqoatS6vD4=;
	b=RhGXNlXw3uTIXQUmAYmpqxdIZ5hKQ3i5zdJTsxYDAL31psfMtyFUEAJfcqeuveMfO6LZ
	 YyHwy5HVg9xpx6B3eCARUKW1AFCD9gIFXkpog5JZSWCH7KDGBWwaKJ6SdlWhQjFKpnxZI
	 T5/YtLofWqsrcGeiPziaEgvZZDAittEN5U9XXnzpVQ+9EGimfeMfLr0CDo8N/E83T9iCT
	 p89X68PyI+SRdZxzLGf/tcrvkyXU42gsuPD/iLCgeJLkj/7PWgjzKRqRG1hgGkoTA/QXF
	 TR4gKBgDOu7jDGZ20lYoL8SI74P7eQsrm2Xxpjio+oT4j/nHCw23TQfv22SCCpwEPtg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KXYl7WHQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016161;
	bh=TA8wtcXhhbDolB4RSrxOe+fE/YrJuJy/cZqoatS6vD4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SeVuyj6A9WpGrJsjhFcWswVDis+1Kzr+vqB6hLJK5hlAg89uGueEct3/hFBe+/HHr
	 lXzrCBk7RtlQKJUNsqkqPyZZwUkE5FB+Hp+GoMOTdSBtVy+/HqoPzpXWvl459ioQ8o
	 537Oo8n+/FFoI48T5VlLJ8yD4+0TtbBbf3vpe8WlvDL+Xkaho0kmkakj6AVQ/slVRi
	 of7ELjI7qzXygM3EEHs9EhGiX3za0E/SBlIU/3klhNACy/eoOYq8W/LKtm0/cCLSQu
	 vtX3k8SzaDhkWEwiieSIworVdF314dLaphujVHO2B2KnLWaLDY3ik96M6ZbfZA8zmW
	 7D06ZumP6swRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99B1D40B1B;
	Wed, 23 Dec 2026 08:56:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6911A22B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5A7AE40B47
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AcYLcDrfz4dZ for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 677B140B3C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=KXYl7WHQ
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 677B140B3C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:56 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8YxQxYPV5J9gI8ZxCinC; Wed, 23 Dec 2026 09:55:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016155; bh=zMGZYY2ANjZfojCJQCpmSdy5h4HfbspTietO4Bc6VgY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=KXYl7WHQ7RdRXpTov+jNXVNCd9tpE4sYthXOGC6zpvqEEqfcok+mPLs+RNg3zQI6w
 MDlAMhknMCQANfXp2Cj0TF+fAisEvCVtzA8DImmdWj7vxa1nSF9YN7IQoZ0pcOCTib
 VMh4cgtRjq3Fk76IjIxNp39T384yxi32EzJdYEGcKR1XEyZBLVJAUiiuHQm6gUvu1W
 ZZQXXx/FHMgOuXOCDK1sulpp9snHcXUD0xn+XYvHipVArpoA3tlM7ck6Ind9DwOwP+
 cNRdouq/sy2Pd+1HuMU/Bhii7wxuSQ2wfRQr1lPN+FY1xqu3T5xE8bWYZfYEia0opi
 wZys1McdUtPzQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: jeanmichel.hautbois@yoseli.org
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:54 +0100
Message-ID: <179801602287.3730859.13965143747655030791@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260607130219.1350128-2-jeanmichel.hautbois@yoseli.org>
References: <20260424132326.825570-1-jeanmichel.hautbois@yoseli.org>
 <20260607130219.1350128-2-jeanmichel.hautbois@yoseli.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKkq4hliGapWVn6+Fu8J5f9saCuyvDwcM8ZXXIkewL+UOOWOxvj3Ktp/Y/HhR3hhaOzd2rKM/GeBNV1roNoRCFKuWpemfhvrkquYQoOVGiKKwa/jyqDY
 3l9kb+x3sIOnWpv+9XmMSlUdU1b7DJRaheiWk+mhTJ+sfsM1Hh9OhOfyeUvapX4kjNq7tTvg/vhA36oHdR7sVmTYhCofJzSBNd0GinBrR5pNinL2piFUMuLs
 YyzEJJdViz1NfJDf1v1/5IemgQu1nwfAI/946YdYE9A=
Subject: Re: [Buildroot] [PATCH v2 1/8] arch/Config.in.m68k: add ColdFire
 MCF5441x support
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jean-Michel,

> +config BR2_m68k_cf5441x
> +	bool "5441x"
> +	select BR2_m68k_cf
> +	select BR2_USE_MMU
> +	select BR2_SOFT_FLOAT

I rebased this onto master. olddefconfig selected ColdFire, MMU and soft
float, and printvars returned 54418 as the target CPU.

> Add the MCF5441x (54418) ColdFire V4e variant to the m68k architecture
> menu. The 5441x selects BR2_m68k_cf, BR2_USE_MMU (V4e has an MMU, unlike

Could you correct the core designation in the commit log? GCC 15.3 lists
54418 as cfv4, isa_c in m68k-devices.def. With -mcpu=54418 I also get
__mcfv4__ and __mcfisac__. The V4e distinction matters for the branch
instructions discussed in 2/8.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
