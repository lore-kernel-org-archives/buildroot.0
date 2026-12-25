Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4932D606A322
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e5dIhmkK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2425160626;
	Fri, 25 Dec 2026 16:25:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hrevka0SHVdF; Fri, 25 Dec 2026 16:25:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 47BD66062A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798215917;
	b=UL8WQj5OsfTw0z8zuabrMYUfZFON7eSAX5LCuIQWgrUAi+BKevPHBZSPu3Y7eGm4TG/J
	 kkzhnsE2y4NbWaDKSMrCsbRgPzt8bA45sS7Xjd9MyYFaGwrBCt/WRI1p6wkMPnzrG4y4x
	 YG72onHKMWvzhDQeLO6Rw0HSsfeBItpgpPaXNi924jrItimECstk5agQDiJLcqOWmNaks
	 befTfIe53PALwL9+6gxo1G/MZNvelY5NFj2/xllSjmGRORSwyCrwmXNyAmiQMTfArwzMb
	 fvBenVKYPaGQVW1kn/xKTy7Mw65q+5+b15Nt2kwN9OhydTGTmsO/ix56Ih8URl1A4fA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798215917;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=9Gq1X7WMiOq3gzlQRZJt/UyIfQ1O4SxmwZsQDvLq+14=;
	b=pvBPomjfLQ4I7Nv7JtR8B4Z23XNRwZ2kC6I8CfrDn3JW7rP9wEX+Hvonu1DZu203saiN
	 dLcX7cwby8wDiR0ksmv+KV35Zj3ZXlvnWx4Clpi0f/H0n1tpSSX0KQKr2xva3NAwRkNAn
	 861sHs1mYRmeBIbBMo4xLnhA2PAFeIutN1Kf9KOhWs71Ala7NMGLKerWiMV1PkQVf99ol
	 Vd4pHvnFRirwBmyPCfHSXD8cNSKMwveBn2wv7/e5e1OR7S3VD9dYTUQBJ7Ss9FrFzyXZt
	 tM3RtOytxFqNYEo9ukP3vu64wFNyKk/QPYcdGxVCamGUONYyzAZEJzVC4zyIaqmjk1w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798215917;
	bh=9Gq1X7WMiOq3gzlQRZJt/UyIfQ1O4SxmwZsQDvLq+14=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=e5dIhmkKlyiAxKVmxrce4U3MtRYt8T9hh8emu+ic2S0BZ71xGhPrctkBRGp8DgQsV
	 3Y9ev4JkAhNh0lgSk1NMsjvSk7eJucEzDA41xj+/4ixdCDRZXedB2XHkEpV0bXcfEw
	 NNtJZRS4fEzW5eOEy+W25QHxlP69t+a0UYS4vrP+sSwtuHK1tULDLsDO3LNmPPsiWj
	 aRnaLe7GRUL132oBwTVTTTPOC3foj4xIk/jWen9uGsjPa7CCE1E2n8ecHVqo4yz7Mb
	 5Abtx02TE2X6yO4rj+l4UanZnxqAWruR8lZSvCYqgdDMN0eAUJiJYtosk3xiXqWXvg
	 rnmFhN765iiZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47BD66062A;
	Fri, 25 Dec 2026 16:25:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id ABD0222B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:25:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 91D6060626
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:25:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 11tlnkYI_ZHJ for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:25:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1D1906062A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1D1906062A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:25:13 +0000 (UTC)
Received: from [192.168.178.37] (unknown [79.140.117.79])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 641232C85266;
 Fri, 25 Dec 2026 17:25:11 +0100 (CET)
Message-ID: <756eae27-5e6e-4dcb-9162-cc406a664895@bubu1.eu>
Date: Fri, 25 Dec 2026 17:25:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
References: <20261212202938.17878-1-buildroot@bubu1.eu>
 <ay6EIsymZOe7dKYs@windsurf>
Content-Language: en-US
In-Reply-To: <ay6EIsymZOe7dKYs@windsurf>
Subject: Re: [Buildroot] [PATCH] boot/grub2: honour BR2_SYSTEM_ENABLE_NLS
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/25/26 15:57, Thomas Petazzoni via buildroot wrote:
> On Sat, Dec 12, 2026 at 09:29:36PM +0100, Marcus Hoffmann via buildroot wrote:
>> grub defaulted to NLS enabled, even if the global buildroot option
>> disabled NLS. This installed ~6.3MB of message catalogue data onto
>> the target if BR2_TARGET_GRUB2_INSTALL_TOOLS=y was set.
>> Pass --enable-nls/--disable-nls according to the buildroot global
>> NLS setting.
>> Also add $(TARGET_NLS_DEPENDENCIES) to grub's dependencies now.
>>
>> Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/60
>> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
>> ---
>>   boot/grub2/grub2.mk | 4 +++-
>>   1 file changed, 3 insertions(+), 1 deletion(-)
>>
>> diff --git a/boot/grub2/grub2.mk b/boot/grub2/grub2.mk
>> index d34415d467..9edd5dd92e 100644
>> --- a/boot/grub2/grub2.mk
>> +++ b/boot/grub2/grub2.mk
>> @@ -19,6 +19,7 @@ GRUB2_INSTALL_IMAGES = YES
>>   # 0002-Revert-configure-Print-a-more-helpful-error-if-autoc.patch
>>   # Target grub2 package doesn't use autotools-package
>>   GRUB2_DEPENDENCIES += host-automake host-autoconf host-libtool host-pkgconf
>> +GRUB2_DEPENDENCIES += $(TARGET_NLS_DEPENDENCIES)
> 
> I don't think it made much sense to have this dependency added here,
> in the middle of the stuff related to autoreconf. So I've moved it
> further up:
> 
>   GRUB2_DEPENDENCIES = host-bison host-flex host-gawk host-grub2 \
> -       $(BR2_PYTHON3_HOST_DEPENDENCY)
> +       $(BR2_PYTHON3_HOST_DEPENDENCY) $(TARGET_NLS_DEPENDENCIES)

Ah, thank makes indeed more sense. :)

> 
> Applied with this change. Would you mind taking care of closing the
> Gitlab issue?

It's auto-closed due to the Fixes: <issue-link> in the commit message as 
soon as it's pushed to the default branch.

When going through the open issues a few weeks ago, I've noticed that 
this didn't work a few times in the past because the commit message used 
Fixes: \n <issue-link/reference>. A newline is apparently not supported 
here.

> 
> Thanks a lot!
> 
> Thomas

Marcus

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
