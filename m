Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B64606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IRfFGkym
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B3DF60627;
	Thu, 24 Dec 2026 14:47:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8bxMcozDPT4f; Thu, 24 Dec 2026 14:47:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 88705606D5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798123663;
	b=jBesGareESfsKDiWGfKQXbb2Di02BgckERBl9T45FyTK6Ty9z3MHxU2EyDzt09P0GAez
	 xaLufs51HVKVj5QLRq9OGWPdUdbGSkVuaTQFn45hD4H/qV5rokDl04ji37loc7Ha2111P
	 peUuItdEhRrm5kIjjeGY+l/Ijil4k6qAIVXSu/psqjcbVAv7g/ZgFwXW6++e62d8hd15m
	 WtLU30VJBG+QWGHmOMjrcaTsGSLGWZbIacUYnypWqp/JX8m11Su+vVCzkN9sXDFvN4TXg
	 OhHerhJrinLbke4AMh6+DmLkCbDKvKqsDy504ntYp9WccZyaCj8+7Xs015CRKZU1cCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798123663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5drtsJnLRLc+KpCfZhAa2tNa0lgR8/bOPWCFI1xUa2w=;
	b=kFpSPfN/4UuZypYoJS+voGCWZcfMeHjErVnzRcCRapQPwP27p/GyLpQ+3VATVoDoUhY6
	 Am97QWaer3vFscTihxYjcF+uTr4fzQjFmZaYwxeT1PSnTN4j48QBjawiygLzoCXIcGCGm
	 fXX/DHhDEdlxBbnU75gQQLDLzcI0J7CxLqEb9qlgaclOcbpu7Q2Qz+ehlZSuzYgZMoUU6
	 gCRpsz2Bw57hLxxMT2Pr9Mcg0LFSNvi5u106sOpItr3deXMbV5HTJKTfxOgfX38Y9RwvE
	 1uzj21tbAIuDBSXDYP1Pgg6ojq4nYYEj5XET/5Ce5tFOp7o1tpSmgTjSWk9ZuinPuNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798123663;
	bh=5drtsJnLRLc+KpCfZhAa2tNa0lgR8/bOPWCFI1xUa2w=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IRfFGkyma40uMY2m7YwHeGTea8hzdJQwNn5rolHkERWxk17F8VBJAdv4GL7111YEt
	 IVpiul2qpGLgFYxAdfisVbHKk4QI+8TqtfWCwgXAdb6lhlXCZTGAz9k8bFORW3QM95
	 nQ8wxcXfArmbvsxlsHXUi1s3r+/YQQh7c2JyzJaGKwMHVVK7ETqJSdUi1UNna1SYAT
	 9qiof7FczkssxtQwZfl9lV6UCaXZtRZa1Y/5wNdo8VBZETx4K3TxpY2tyM30D2uhxu
	 FA0oBNHK16Eip1Kq7HB0oYupaJYTqUBxkMenFdntGrmB2Krw+ABv8+1ZVDljqeg5fw
	 SCeb4g0OLfvIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 88705606D5;
	Thu, 24 Dec 2026 14:47:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B5B8E22B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:47:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A6554405F2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:47:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GVT6LqlsLKEh for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:47:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E39BE403FB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E39BE403FB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:47:39 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id DB64B1A1BE7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:47:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9613A604ED;
 Thu, 24 Dec 2026 14:47:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C81A8102F1ED1; Thu, 24 Dec 2026 15:47:33 +0100 (CET)
Date: Thu, 24 Dec 2026 15:47:31 +0100
To: Adam Michaelis <adam.michaelis@collins.com>
Cc: buildroot@buildroot.org, brandon.maier@collins.com, 
 neal.buchmeyer@collins.com, andriy.shevchenko@intel.com
Message-ID: <ay0wNqDxVNPlO32z@windsurf>
References: <20241104-feature-linux-kmod-build-from-staging-sdk-v4-1-69dd47edc4ab@collins.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241104-feature-linux-kmod-build-from-staging-sdk-v4-1-69dd47edc4ab@collins.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH RESEND v4] linux: Install artifacts to
 staging for kmod build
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 04, 2024 at 08:03:32AM -0600, Adam Michaelis via buildroot wrote:

> +define LINUX_INSTALL_STAGING_CMDS
> +	# Install artifacts needed for module builds into staging for SDK use
> +	if grep -q "CONFIG_MODULES=y" $(@D)/.config; then \
> +		install -d "$(STAGING_DIR)/lib/modules/$(LINUX_VERSION_PROBED)/build/arch" && \
> +		rsync --exclude "*.o" --exclude "*.a" --exclude "*.dtb" --exclude "*.dtbo" \
> +			--exclude "Image*" --exclude "*.c" --exclude "*.S" \
> +			-a "$(@D)/arch/$(KERNEL_ARCH)" \
> +			"$(STAGING_DIR)/lib/modules/$(LINUX_VERSION_PROBED)/build/arch/" && \
> +		rsync --exclude "*.o" --exclude "*.a" -a "$(@D)/include" \
> +			"$(@D)/scripts" "$(@D)/certs" "$(@D)/Makefile" \
> +			"$(@D)/Module.symvers" "$(@D)/.config" \
> +			"$(STAGING_DIR)/lib/modules/$(LINUX_VERSION_PROBED)/build/" ; \
> +	fi
> +endef

I am still skeptical about this because it seems very fragile, and
likely to break with different kernel versions. Considering that other
distros have the same issue, what about contributing to upstream Linux
a proper make target that installs what is needed to build out of tree
modules, which we could then use in Buildroot?

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
