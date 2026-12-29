Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E8B606A685
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N7q3fv1S
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C8F38026F;
	Tue, 29 Dec 2026 14:01:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v0YxPaVL7RSS; Tue, 29 Dec 2026 14:01:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A3C85803E4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798552894;
	b=dZbmY3BlLY0MkMXmQz2lEgj48Ci1+gvPjnEJdWYWxLvvW7hCEOsGdREiZ8gcLIcUxft4
	 4ZHba2P3BsUdUiHAK/qz9/kH7ivRFg2V/2+nBKlWRjW+QBn+scERmCifAlr/rZIxVEPtB
	 nnEdpbv786gYiAe1Yz0zLcmsireSjQcgFDuuxjcpSPIvz7jdXIoMoAj9GokKLmmMehCGP
	 ao0Juf+Ml6EwIt4W6GYC/tDbk5yU9MYUa8FxYSP/2Opo1QDrTNl4HRo03jEZp1Og6TZgT
	 A4pDmFoe8p3Ahpwd2CVy0gSk6ptyqenHT9pB+FA9SCFwHBKaxA1ls6VfIGGFEzdQSzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552894;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:CC:References:
	 Content-Language:In-Reply-To:X-Originating-IP:X-ClientProxiedBy:
	 X-EsetResult:X-EsetId:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=277bxvLutgMlPcBtz2kPAxxZV3lTdsg4F1XA/Nmf00Q=;
	b=T6I4jzGcdtKAa2kMpD2bmBDswYUCoVkN4CitVj+zhkF8aSWZ+0lHbpqlkSfVUAXhCas3
	 rHvQEt6WUzx1waSWUOMl/k71JVyp4Z/BDJ/1+1KzZjKtJqJlPstBdASXcD5MEQJiR66WC
	 CzgyAqLYHUTcWhd3+y9gdUNdqfVAdNBYWzKeK5cijhvWISZL1E0NtarlmSBEnqI5ZjqV4
	 81FiZxEHh5lh8fC990jSUGlwHFW8Nt4IKjbTkRgzw5ETk6tCx9avvlcdAWZq0d6183aML
	 fbhNqo2OxmKdZLVEj97c2Jxky22TswfoexzxNwTL0RSNSEUkfUOFy/pIuhuPZ6RI1jw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798552894;
	bh=277bxvLutgMlPcBtz2kPAxxZV3lTdsg4F1XA/Nmf00Q=;
	h=Date:To:CC:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=N7q3fv1S4ism5m3fSukWN9FPYMJPraTwrlZlCznj360TGukoWtcNW/qF2vj1PyvZM
	 UIvw6ehXgPlrkoIjErg7ifubCe4CVNtAqNzDRPw3KObeDnY0Kul307moE/gRQk0Sru
	 PAn5v6f1qvTeI4FUh6PCkH+nJRy2KRpMU+dYMW3bWmTmWFVdhny4c6F+JzTFlT9Kf4
	 hm1yU7sNPawIhTtC5u5fEwS8uUFmfsyQJLt96xYkDv0oOLrY95ABhfm4jXv8L5wBc1
	 itvN7Pggx/W6BCdL/HuQobuN8lIrOjucaIzBFLYiZBfWIgcMlnkWCjzvr7pri8m1+H
	 5jO+AsC4MdHXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A3C85803E4;
	Tue, 29 Dec 2026 14:01:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 45C38296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:01:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2B81780B59
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:01:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kKm3VuL5nSk9 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:01:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0E231808C5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.181.117.226;
 helo=mail.actia.se; envelope-from=john.ernberg@actia.se; receiver=<UNKNOWN> 
Received: from mail.actia.se (mail.actia.se [212.181.117.226])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0E231808C5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:01:31 +0000 (UTC)
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 15:01:28 +0100
Message-ID: <a1d8cb77-5a7a-4a37-b350-3edd958b3030@actia.se>
Date: Tue, 29 Dec 2026 15:01:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>, <j@j-ernberg.se>
CC: <buildroot@buildroot.org>
References: <20260614155328.304282-1-j@j-ernberg.se>
 <20260614155328.304282-5-j@j-ernberg.se>
 <179801602332.3730859.17838072936782140506@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <179801602332.3730859.17838072936782140506@benettiengineering.com>
X-ClientProxiedBy: S185ANL.actianordic.se (10.12.31.116) To
 S185ANL.actianordic.se (10.12.31.116)
X-EsetResult: clean, is OK
X-EsetId: 37303A29379CA95B6D7265
Subject: Re: [Buildroot] [PATCH v2 4/8] package/{skeleton-init-,
 }systemd: Install legacy.conf from the systemd package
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On 23/12/2026 09:56, Giulio Benetti wrote:
> Hi John,
> 
>> +define SYSTEMD_INSTALL_CUSTOM_LEGACY_CONF_HOOK
>> +     $(INSTALL) -m 0644 $(SYSTEMD_PKGDIR)/legacy.conf $(TARGET_DIR)/usr/lib/tmpfiles.d
>> +endef
> 
> Moving this to a systemd post-install hook makes the override order
> explicit. Could you keep the original install -D form with the full
> destination $(TARGET_DIR)/usr/lib/tmpfiles.d/legacy.conf? I tried the
> new command with usr/lib present and tmpfiles.d absent. It created a
> regular file named tmpfiles.d. An explicit filename also documents which
> file is being replaced.

systemd has been updated several times since this patch, with the 
current systemd version it looks like this file can simply be deleted 
instead. systemd 260 removed the sysv-generator which needed the subsys
path, the rest is identical with the legacy.conf upstream.

Best regards // John Ernberg


> 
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
