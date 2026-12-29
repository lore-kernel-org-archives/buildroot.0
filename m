Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054A3606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e7jFlvhX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CE8436068F;
	Tue, 29 Dec 2026 14:05:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lXBIBpbimtbF; Tue, 29 Dec 2026 14:05:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E878060697
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798553141;
	b=K8AqmyTQfOHX7Vf4a4yWDzqoGI1oXl59FNUTmp8NKooEkCnG0ObM+Pgd0Zhlm0EXpUb8
	 ZsBWjjgnoNx6xcoJsV/K/uHFKfyi4RT6N3aIhfzQu8PrI36eeJ6UrIcNaVdSlxrzKomhJ
	 GlYXrl59zpvJGZviN+JNUo6VMZbzxGJfplCBeVf9rr7eqb0rX017mLkUggYxRdq9LTswv
	 QjQ0b8fJqr0ZfIEOZpayNHTjH1ZuyzZ8iu6pyJrmznogicVPWqUgqis4+ibYJig5j6ues
	 PnWCyHdBNuLQFwN/p3z2mh/JFVyIHOzK2L6haTZ7JJfrghmVTTgRgPxOfBuOJJaFW8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798553141;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:CC:References:
	 Content-Language:In-Reply-To:X-Originating-IP:X-ClientProxiedBy:
	 X-EsetResult:X-EsetId:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=YLP+UC8h581gGbUEMLe/xQkHucZUP+FpqWhYSuXgDGE=;
	b=p1zyjqAO19lkuy9YVx4JxJkkuPR2LfwVTgOoSKpIrBe+JdkrVyH7gpYD7vaeM9IlgHSy
	 7E+GAsyLfECDdoUuxudCp781IIh5XbHQrwujGf0I+GhxELw76D3sxv876WRtvanC6G9H3
	 0JCkStd6sMEBJC+O8NVo63qvukVmc0/D1gTOX1Qj+kCw35fudYk2mL+u0cmaw2EW3eUpn
	 5Ezs10NbiP9+iWhICAS3pQjsTmR6pn2Skee0q31Tm/RtaKkkkxvLQEPRJm5WTSPzePYFR
	 YxP7w30XgdLjTFfoiFiODfTVvjCv4Fhijy2gdixeT6Dxb7Eq3w6BVJlLzG+5/8IhxRg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798553141;
	bh=YLP+UC8h581gGbUEMLe/xQkHucZUP+FpqWhYSuXgDGE=;
	h=Date:To:CC:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=e7jFlvhXThwpepKljdIR1z3B9kpKYCf9RaTsJZ4aAHVaNxEKtbw5vK/lpyh9D8hJt
	 jfaYNkfYxe46uOFY4z/I79xq9ZWKB/cYo+UwF06nCKDLU7qXDjfUDsJS31O5gOKFJb
	 bxFOvtKYrOwVjkUIKCmffzxZ8NhwXYB13++/Mfh4+ScFRyy15sNScE5g68ImngRnw/
	 RzFcBBHMmzZ/UNg3+PPFH5AVByP+0FsYh2roNdNA7d9C5BhCZ8J0li9FsVdQCFkiJI
	 bLNmU0vWPZMuNd/hhiQSJ/u5ZFrKR1JPo/g3YtUjFZYFsINL1d45SIoJdgak98fg1o
	 ypSiYd7skhPYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E878060697;
	Tue, 29 Dec 2026 14:05:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D5FA91A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:05:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C7832807D8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:05:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FT2UeglOvhhe for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:05:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C0D5C80724
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.181.117.226;
 helo=mail.actia.se; envelope-from=john.ernberg@actia.se; receiver=<UNKNOWN> 
Received: from mail.actia.se (mail.actia.se [212.181.117.226])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C0D5C80724
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:05:38 +0000 (UTC)
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 15:05:36 +0100
Message-ID: <a4e72b6b-a0f0-4ea8-b613-db353aaf1377@actia.se>
Date: Tue, 29 Dec 2026 15:05:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>, <j@j-ernberg.se>
CC: <buildroot@buildroot.org>
References: <20260614155328.304282-1-j@j-ernberg.se>
 <20260614155328.304282-9-j@j-ernberg.se>
 <179801602341.3730859.15543447995001839962@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <179801602341.3730859.15543447995001839962@benettiengineering.com>
X-ClientProxiedBy: S185ANL.actianordic.se (10.12.31.116) To
 S185ANL.actianordic.se (10.12.31.116)
X-EsetResult: clean, is OK
X-EsetId: 37303A29379CA95B6D7265
Subject: Re: [Buildroot] [PATCH v2 8/8] package/python-html5lib: Drop the
 package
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On 23/12/2026 09:56, Giulio Benetti wrote:
> Hi John,
> 
>> +config BR2_PACKAGE_PYTHON_HTML5LIB
>> +     bool "python-html5lib removed"
>> +     select BR2_LEGACY
>> +     help
>> +       Upstream is no longer maintained, and the package does not
>> +       build with setuptools >= 82.
> 
> The legacy and package menu hunks need rebasing. I put the entry under
> the 2027.02 legacy heading on master. With the old option set,
> olddefconfig selected BR2_LEGACY and the next make invocation stopped in
> Makefile.legacy as expected. I found no remaining in-tree package
> selecting python-html5lib.
> 
>> The package will no longer build with setuptools >= 82. [3]
> 
> Master now ships setuptools 84.2.1. Could you include the actual build
> error in the commit log as well as the autobuilder link, so the reason
> for removal is still clear if the log expires?

It was hitting the removed pkg_resources problem, but it was fixed by 
Bernd in 933d454d22146b6fabfc178091e7b0865634d65c

The package is still unmaintained upstream though. I can spin a new 
version if there still is interest in a removal.

Best regards // John Ernberg>
> Best regards
> Giulio
> _______________________________________________
> buildroot mailing list
> buildroot@buildroot.org
> https://lists.buildroot.org/mailman/listinfo/buildroot
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
