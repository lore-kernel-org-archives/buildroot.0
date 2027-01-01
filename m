Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962E5606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 15:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YQ/EPU4E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5044A4034C;
	Fri,  1 Jan 2027 15:13:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ozPAMgHsRs9v; Fri,  1 Jan 2027 15:13:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5D007404EC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798816399;
	b=UnidKwJZJihdr4b79gmJq9ToF0iPplxGQ4C9kiDk5F3f4R2fb6NSu1oF1bzGdwTs6IdC
	 Pr05alI02Gcg9yGWCMgpCY813wl5XXBUFAjNPdDtkr6CcHaU1MYTleeOdh3COMda3mcdb
	 /Ufgwhukij4NPmbzG3xHBAf0xtl/N323Tr1cXkOwv1ETFwhcOueyPs+vrz4QEyBTBehJ2
	 vUVDY+EmiDtgQOrcnBECWKOGIeuImBG4EBCInPpPRdNzJNHV3zAzLZ2+VFJSqH7wh/72p
	 F6heM+6r58TmU/VXeLFXALjGj0bjeQKTVaju60R8xapt4CkmyBSLBaTthCzab3WDbUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798816399;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=OgWtLpvDG0Pv6NOKcYU33rL4Xy6fqeofzLPHj/tSbzE=;
	b=BsLEflO2NJs/DJC7KyBndx5DA+tf/yCqof8yzutq0ZzKR/j+tHN1eVQ/fjnC9yWGLxrq
	 9BLr8UBBqzK5gzEwidGYcEoHTxqx/0Csum8M4IVg1JRskiIw0PR9ZH5Brp9uM8J/s4Q1f
	 wThxJW3wfDgLKR8EIcCA0xIBT9NH6FML648k6gwDNE0XLXe6fEnfbwPRLkQalWjhHfsUl
	 HeVKoRA8LoviFjqXIWFFrYujacP2ZpVvziO/yin6mRA175RZhqQ9LQaGghwrOabu7AgSy
	 Nw5lrMJdXrdktbZCH31DcvUZ/pV+VTRiPAj2dhitqtWL39y0UzwuvyY4l5CBnWcj2wg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798816399;
	bh=OgWtLpvDG0Pv6NOKcYU33rL4Xy6fqeofzLPHj/tSbzE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YQ/EPU4EGTOHmdHpSLBWvLyh+zuLNttxqB3MxZLB1L1NnYLk/BtOIFUXQ36U0Mf0T
	 qwUa3jqrg7Ai/QJ+VXbJiI8M7Cke8Ipocz1IN2d6q2s/2Oj6hlMD7tGnpKiS6YcIjT
	 i0pf6mcHju/EJVIYxZFUHOnX5+AthE76qSMEKXLQc3CwB58UzitplWS6q3DTTGqgdp
	 /c8wdnTnNUAn6huEtkzBh3lJlxrDJDWlo0MIHaDoHGgiCBwP/xZjhM3/A0sS5/6RAh
	 ajnoPMcNdTDhVjYqHUTA+HQ0rawg4rUe16dyV1yEJ0D6ytIn815oF7Gh/A5UDskjt5
	 coNtwMKLGRyJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D007404EC;
	Fri,  1 Jan 2027 15:13:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C8E13C4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:13:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0D9C2402A9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:13:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XG9re4INQ7dD for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 15:13:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CDAF6400C7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CDAF6400C7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:13:15 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id C35F5B00548;
 Fri,  1 Jan 2027 16:13:10 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 16:13:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 16:13:10 +0100
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261231134643.1521168-1-fiona.klute@gmx.de>
References: <20261231134643.1521168-1-fiona.klute@gmx.de>
User-Agent: Webmail Free/1.6.22
Message-ID: <8a2bf6052b1104a72e6c923f4cabd3e7@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/musl: add upstream security
 patch for OVE-20261229-0001
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 14:46, Fiona Klute via buildroot wrote:
> Summary and overview from the upstream announcement [1]:
> 
>> OVE-20261229-0001: musl libc: elevation from CAP_NET_ADMIN to code
>> execution in processes using if_nameindex/getifaddrs
>> 
>> Overview:
>> 
>> The netlink backend using to implement if_nameindex and getifaddrs
>> in musl libc does not validate netlink data structures, assuming
>> they originate from a trusted source (the kernel). However, Linux
>> allows a process with CAP_NET_ADMIN capabilities to forge netlink
>> packets to processes with an open netlink socket.
> 
> There is no CVE as noted at the end of the announcement due to doubts
> about responsible handling of not-yet-public vulnerabilities. The
> Fediverse announcement is a bit more clear about the reason:
> 
>> This is because MITRE no longer has a Google-forms-free workflow for
>> submitting CVE requests, and offers no reason to believe Google will
>> not take advantage of early access to vulnerability details through
>> form entries as LLM training material which may then leak.
> 
> [1] https://www.openwall.com/lists/musl/2026/12/30/1
> [2] https://social.treehouse.systems/@musl/117872469214191918
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
