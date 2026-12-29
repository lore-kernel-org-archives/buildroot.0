Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797A2606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jtZjoKnV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 50FD980A78;
	Tue, 29 Dec 2026 14:07:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I6oCUwvay_uB; Tue, 29 Dec 2026 14:07:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 780D380A88
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798553233;
	b=NzJlKZvfYsjrKkqJE/asMAhPbyOXFMDMMYkG93I3KZ1xa9AaVZzuYZsQ0AJdbj4n4Ia4
	 BEO4/PTfWh4llF2t+wRDsc6JQ1x9dINcL+P7bpAgv1Pv55n30v3edQN1e++L2tl5cgnKP
	 u4e7Um8tIm0de/5Ejq2j6t725p7llvybaKOJThcLwRkXYrr5nwat6lxhPAIC0KiTc8b6p
	 o3U0YEtsQS5S7OhLhmJpCcEbv36v3H4hjJyGkVLPimXwNp8IixBMB12PyfPJUp/vEy6LQ
	 Vql42yEQExxZYzGJK/hg6NNkKn2FOnijQxslBJz3vfAltm3uzVvk3hbKwVtPDWETXmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798553233;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:X-Originating-IP:X-ClientProxiedBy:
	 X-EsetResult:X-EsetId:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=6kJ6Qijq7yJKvyoUvv627wT6oHkTXqF6cFPUM9tHcw0=;
	b=iL4ynKRFqmp/2Var0qTOgvHuzcbIiOnebDCo/CPnLTgA0H07KQjm8uMY0qx8NCfkpoLx
	 p/BV3BRMtWX/ZJmbfuqNnqdWVuQuzBYgKlvAO53pv35ZkgEuMgHyt57uTOxu4RfvAeITR
	 KcRy/5HfWCwbGN7sRbgp0NDjqeQnicTPbUs8Z5EVX2LS53riCOp7eF0l2ZdYsQxRSFyd1
	 UJ9KzpntDAmtZSzwjjlfP8gBE/W4uk62RWBlgXQ7oMfgM+dhE4cS8sukHxpf/fr2viDJh
	 Qk8lulLuVjGdDXW3GMvgMZdpg5xeNf1i6uE4tpneusWjuFDg66hNYgq6Hi2tmq703iQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798553233;
	bh=6kJ6Qijq7yJKvyoUvv627wT6oHkTXqF6cFPUM9tHcw0=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=jtZjoKnVVPRp4AQb7Ax/V5DpbnsUqZz8LP7anXEbr77wtQrS3jD/0o3x5imZbRMxZ
	 +12VVJm+QUp57y2j6lWSrFH9Br+y9HX870ZapUmHiMh7LDhNh4ImnFCFaowKIR4n/2
	 VAoxEwzpbZ3ZZH/z5JVyiX/xhmRO2mMm2BcgZik1TpdgqYWLSwCrmLXF0WximxMWxA
	 l0TpOeYhlVFsbUb9WDJyK3CKoK9QNsUgt/3Y6TxArLv4llj95WVk6fho2asHN8CfH7
	 q3ulPpkwzdKZJGcoSODlf1qDb7GiO3TmFz32aQQmsUFIkLRxTt9dkLS5JjT/8qY7DM
	 Xk34Z0kSsc3kQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 780D380A88;
	Tue, 29 Dec 2026 14:07:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FBAC1A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:07:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 44FE14008F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:07:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1JI5Mlatmkci for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:07:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 35CD84007C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.181.117.226;
 helo=mail.actia.se; envelope-from=john.ernberg@actia.se; receiver=<UNKNOWN> 
Received: from mail.actia.se (mail.actia.se [212.181.117.226])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 35CD84007C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:07:09 +0000 (UTC)
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 15:07:08 +0100
Message-ID: <2e9c6166-0cfc-4ae6-a36c-db242d75f62b@actia.se>
Date: Tue, 29 Dec 2026 15:07:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 <buildroot@buildroot.org>
References: <5ad95a75ead3b2637aeaf4241bf4a42bb9a2864c.1798207954.git.giulio.benetti@benettiengineering.com>
 <33be9c4adcaebdecdb0fef3113f0a1a40a573108.1798207954.git.giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <33be9c4adcaebdecdb0fef3113f0a1a40a573108.1798207954.git.giulio.benetti@benettiengineering.com>
X-ClientProxiedBy: S185ANL.actianordic.se (10.12.31.116) To
 S185ANL.actianordic.se (10.12.31.116)
X-EsetResult: clean, is OK
X-EsetId: 37303A29379CA95B6D7265
Subject: Re: [Buildroot] [PATCH 3/3] package/Makefile.in: let msgfmt find
 ITS rules with per-package directories
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: John Ernberg via buildroot <buildroot@buildroot.org>
Reply-To: John Ernberg <john.ernberg@actia.se>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On 25/12/2026 15:13, Giulio Benetti wrote:
> udisks fails to build with BR2_PER_PACKAGE_DIRECTORIES=y:
> 
> msgfmt: cannot locate ITS rules for org.freedesktop.UDisks2.policy.in
> 
> polkit installs the rules in $(HOST_DIR)/share/gettext/its, but msgfmt
> looks for them in the HOST_DIR it was configured with. With per-package
> directories, that is the one of host-gettext-gnu, where polkit.its is
> never installed. gvfs and any other package translating polkit policy
> files have the same problem.
> 
> Export GETTEXTDATADIRS, the list of additional directories searched by
> the gettext tools, so that the HOST_DIR of the current package is used,
> as already done with PERL5LIB for host-intltool.
> 
> Fixes:
> https://autobuild.buildroot.org/results/ce3524868e6a225b7b52e33bdc368773036d8d5e
> 
> Fixes: c20d31baf471 ("package/polkit: fix install of polkit.its")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Reviewed-by: John Ernberg <john.ernberg@actia.se>

I've been hitting similar problems in per-package which I hadn't 
debugged yet. This looks right to me.

Thanks! // John Ernberg
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
