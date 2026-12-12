Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DFE606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OTvgMT7C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SPhnGJFu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ABCB8810C7;
	Sat, 12 Dec 2026 15:32:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 162t9FpO308V; Sat, 12 Dec 2026 15:32:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D6C4380FEF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797089541;
	b=AbE/JNLVbbqpdLKUk6m5iG6/WH4Y3D4o5L24kFwtzw+MevfcJAkVrV9XpfOvqh3udAzi
	 W4IGBuYBqzxHd3jYg9zQ6uNUA8Qsb0427+p8AB8TtV4f62r6VVwt2J3NzoOokL6kTUE39
	 8DHS4ljVm+wTadC7oXb6xWQCmKJPby7Gh6kHaUr1USAPL6tYnNB5MJ1vcQQLaYylw2oD2
	 6vD1jQd5Xh/w5gxBaCC0jsCUJOZ8REh/5A5OPdv3k6qH7/ZNKy0eEisOd2vFbPHBvnmlJ
	 DsyOCNFL1RfVuIYCyqM6yjxUFG3mXB+fu2tA/LVmdshejI+Y6c2hyxFL7u+mLuuLxGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089541;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=2PzX/HLSffqr4yXXb+OdodhFZxBOtxkr5VZeb6pGQ1Q=;
	b=H5e0C6NEgC3u3tW/B/cAVGfUVAxCLlvbgLXFC0i+FYAhGW+hVmp34fCLxk0Lc/D09g3R
	 R25T9cQi4NVQtKkxF5+T0/GM5f5HDXuaj+VxfV9w5/tvOB7C7StSVC55k6W7rP26SmMld
	 gvtIhWt1TgTHF90cKtwBPzXBwXrgyPVBMMpkdkMCG1vQk3hPSOjzRGw1yj4Q6R33YXXxL
	 kYjeE32GiS1vrZtvvM0qLO+PpsFDT+5RTX1DSsNp3cGJ8Bb9TqoLL5h0TRq38NkTWN7K8
	 Cy15+jccOzzjppkMnlYolhd5wOWHGjJfbd8empR1JysMs7v9NnBq0xV3SGr42r04JHw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797089540;
	bh=2PzX/HLSffqr4yXXb+OdodhFZxBOtxkr5VZeb6pGQ1Q=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OTvgMT7Cq0+dAN+e5M2xau3OSagMcXfh4DFHgDD67gDlaLNgYXIyKvDQzJJ7yWohs
	 7Qkxm5UqyGzPvUBDZOZ/QYIC+PA92I9DVvJS4rZ9vMexMxZghnWUJxCC87+U+7N/Sn
	 uhposhLWI0S9ToLpMTB06iOyq8EkNoIyTLUsRdURQRvSi+Noc4VVys6FiuXTVWJ5S/
	 X+juzTod9fILDVUPyGCtm2fV9QOyZU/imIRT/xkdZe1S690Tz1xJmY62daOLOgb76L
	 nS1Z7AiY0VaXFt0ewtT9mvWbIbrWZ+RG88DCD/mP3gtbdUU5DsaKeY5bHLoVj6jxhK
	 Ddw56uTuoL5Jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D6C4380FEF;
	Sat, 12 Dec 2026 15:32:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A89525E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0C84540BC4
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gu320TEZCvp9 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:32:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 29F5A40BC0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=SPhnGJFu
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 29F5A40BC0
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:15 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cP52xcHUdiOfWcP53xn9QU; Sat, 12 Dec 2026 16:32:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797089533; bh=HTaRQ4nYIkJsbNIhxrzdqHHtIxObC3DiBSIZ3b10Bi0=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=SPhnGJFuWg1AYsCo9Z4vOqQ1UJ12fieZ2qHU0Q0+TdUf2rBxFh+8cnJZzME9YkbX/
 q76qqYYt7JQDC4R+vhHKBV8XfxiD8JfTZZTRi1vy84P5xQxIbvV7WqvuNhkzh5BmDb
 P4Ck0Y/+B+IURkCNPxdAFoqpdScqFNGPsQIww/4lojYWI7VXU7iTzxpmriGdDKMs1N
 oNUH7xAuWXOg8ROjWtPuKnmaZ11nKYGwpiLwEqLjm41wl6e0u8qAUK/BKlcO2UNFaM
 7MH6FDQ3CffOQbFq6lvr8aDAvISdMmWkackCZ/dem14mfhmHetqctFuXAAVUjbkJid
 VJWqtWwuBdbyA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Barrie Slaymaker (he/him)" <barrie@iotamotion.com>
Cc: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:32:11 +0100
Message-ID: <20261212153212.1590811-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <PH0PR17MB5727DE48E5AF3DD83CDAB0F8B7192@PH0PR17MB5727.namprd17.prod.outlook.com>
References: <PH0PR17MB5727DE48E5AF3DD83CDAB0F8B7192@PH0PR17MB5727.namprd17.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFE2MW+zT6N983EaT3uELIBXtGkT4RRPB6zPkRGkY2+MWGxjT/Jf3jXWRCYG/1oUXPWhlk7PHtyMyAesC2ubT3H5kV6lAZztkZ/ysR6dNmIOl4e7W5zt
 0RViFMve/CbufGwaViBgdJJc6YMnyqj1m7/WlrHjeN9A8z0IWCzwV99IMzvGnuYCZ9cf/bIeViRzQ0JTSC7IAlLZS1FIn0Of1v/+sw229WBsNexQfYnjhuGs
 ZCxhGyHkpSMqX9VSqyMiww1C+m4wULS0I2ie3FVQRkc=
Subject: Re: [Buildroot] [PATCH 1/1]
 docs/manual/customize-configuration.adoc: warn and give workaround for
 surprising `make savedefconfig` behavior in some cases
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barrie,

On 15/01/25 23:07, Barrie Slaymaker (he/him) wrote:
> +NOTE: A few of the files in +configs+ set +BR2_DEFCONFIG+. This causes

None of the files in configs/ set BR2_DEFCONFIG. What happens is that
"make <board>_defconfig" itself sets BR2_DEFCONFIG to the defconfig it
loaded (see the %_defconfig rule in the top-level Makefile). This
applies to every defconfig, and it is intentional:
"make foo_defconfig; make menuconfig; make savedefconfig" updates
configs/foo_defconfig in place, which is the workflow for maintaining
defconfigs.

A note in the manual could still help. It should describe that general
behaviour rather than "a few files". It could say: "When the
configuration was loaded with make <name>_defconfig, savedefconfig
writes back to that file; use make savedefconfig BR2_DEFCONFIG=<path>
to save it elsewhere."

The patch is also whitespace-damaged (Outlook rewrapped the context
lines), so git am rejects it as a corrupt patch. Please send it with
git send-email, and wrap the commit log at about 72 columns.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
