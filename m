Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579DB606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 04:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CISSo34z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C87840311;
	Wed, 30 Dec 2026 04:30:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ABqZHdXpgPpj; Wed, 30 Dec 2026 04:29:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4039A40396
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798604999;
	b=Uf29EWlOgeGInqPR+YVOLEbhoh9AOS7wo0E6ADHpXgmQJ66GDbmzR+dTFnHeEm1GpA3Z
	 8V1nvywrXbJeNbZvm0rdV2K1DvB9F/fuPSiW8K5Z23nxW8CGcWq7p0hp452bZ3Ke2bkqB
	 ukUFCihkSF5q0xT6Wveq2Nd7CWLHueL2mgcWWyzUe8ouu/QltJRkP0PXAdN8smALk/Svq
	 Fzs7C8zioHon4w+41U8IXuZfhOdb3ayHG7tnmljaZtuAGTVH/tmvzHG8UgaDC1eWHcsf7
	 54aoHUNJoWwibq71ulqh1nCJ2WEnFTHC1xSsH8Du/5j+sTpi6q+dhWAZmoSVzQfoC6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798604999;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:Autocrypt:In-Reply-To:
	 X-DetectorID-Processed:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=6H1FZK9m/cZ5zJ+QPYzw573SlH504i/BATrKc0bQOFA=;
	b=GHv4kkMFZ0UHU4RnkedfMKq8A24BaaP6+ZGU57W83dVfq3BUbpVPHfhXCWG3jOyinzCj
	 cCUnfV97Ov98mgyrtWsQFK4fANAWEYOaAJXj8PJXc5fiJQr2UkRDcKkUWGwDVQVLcGluj
	 YyWhUlx2NnHe3qoWtv5q8YUkC/xidK/q43XJxRvjs8r4vEA2pHLEN2Fk5g817Vxrfl+PE
	 Xzg4AMIpy33cqgJspRtVpt/U6r16l7kMxQpKbiKXaG9cLaKu8y5GyMs3YwJKoM6xDkttv
	 +/HSaGg/JQ9hQ1KdX+W8y+izm9VWEUd2ppyyaUvVWyZTo+Isy2L00Hwekjoqc1amrEA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798604999;
	bh=6H1FZK9m/cZ5zJ+QPYzw573SlH504i/BATrKc0bQOFA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CISSo34zfetQhpX78MPDVaVKFhlEDO3e3dvBpgiHesaDhkSfeirrGWZQT+GbpQvN0
	 PV2X17a7nPiGbCI10xLQAsYJe9hYFTG4RdH/Qj6nSRqGNvW8Y/sQx8qjcotQlfeDXf
	 C3t6htur10zIw23v34tzYD6N9bhiayUgK50Krf9gm4axSkiDzCmkjVYA5JLGnzA8Nt
	 yN6SD9/w78TegiYHbliO22exTWUWx3djymujDdu921mB19Lt1rd0goVMcG05vYkhRN
	 zAkLtw85N+VsZCV22ADuDFw2WErYl0bpygtirRlOi9ZjCQ/HMusbgNVXG6AaePmGz0
	 KGPTVG9CR2GLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4039A40396;
	Wed, 30 Dec 2026 04:29:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9622F760
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:29:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8846980881
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:29:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k4ONO-0yTi5z for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 04:29:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B2CFD80879
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::663; helo=mail-pl1-x663.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pl1-x663.google.com (mail-pl1-x663.google.com
 [IPv6:2607:f8b0:4864:20::663])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B2CFD80879
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:29:56 +0000 (UTC)
Received: by mail-pl1-x663.google.com with SMTP id
 d9443c01a7336-2f7726a6457so31999185ad.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:29:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798604996; x=1799209796;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GthNyYhno+pWr1l0dzTVlW27XQ5smiNn7DQMGsDOCkA=;
 b=p5ml1iY6V+IbL6ib1v4vi5kOXPZmMhrK+Kzv6gmlLbl662/yndK0ZTjz/FEvlnC7jY
 vbVTlQYV6UAxiSb86n9En0hLaC14rdqDxPw7MlvYSp2MUlxRvGmKu+/DYwtxXdmQsSzA
 arAT+JSIZ+M4n1VP/uOH+umyxWzmaGzc1OH+nOpJqIf00VgMmwvsErUvIqvQQMh1flc3
 jSQwDuSGLVRRbr4ebqX9DQf8SnPI05jxVlKHBZdZr9LtilYMfzwxhlDI7ADaoYlh6C4M
 V/QgPd17HO0/6+DIbtIlBNuiyUIVEONG4AAftBINEK4b0n5QxlSAFlvFoXFIhTqEqwLz
 PdxQ==
X-Gm-Message-State: AB4q+uEw8snd46ZFfoEKOW4AkNsKgMo1d10YGNa+y+oQcJzWLC2N14VU
 /keKjpM1GGnHxujMcAyaKwEJc896zvFUocVTAD5CrAhigFu5RVhk6sKviA9yqk6scfzUAH5OLnH
 IJmj0yYA4ZEzEsxYsMi4ddhsAP6xSUZCN5SXUmU4rb3t3JLObqzmyCIvxGicVDxlGA6iZNtt96G
 47SapX2U+qn0qc/cruQJsDYryWgJ2M79Pd4EZpc98zBBvrppeOIbiqDT0ncxfMDRAtELtfVvEkh
 LQV/64kvX5dyynjBQ==
X-Gm-Gg: AZFdTZfcuk3P2mif46pjbiyX4uFPGwOsTQnBdo2V6TsZve8IAdruvAbCV5wqoTWJaYA
 y4XkOklX+oMswWQ/rW4PslGvEZItwneGsBg/Ydlc+kFZTh/pVJ1SoI9+/x5JMyrNLmvU9cci8qx
 y1SaXvyRUNqvWAbFx1+rzelgsrNc67euVsrfxk52G7EvtzK7tnEZ3ue9AQAXiBBdIqBXQ273NXl
 1DJUhcWJ4CtD80ptYh//X75zNR3fAMQuktqXP1ch1tapd3iy7F4G2NkcE0mbWBVJauYuIH/3kT5
 QunC9vg30otpHj9SxYE1TYauvhDXotNE2jJKp26Pc6hCPf9d4NK2Fq8u3OphDKX3pPNPaXF/sOl
 yKHcZvkzmwVqbjcsZzIA6yvQB0Ty8Bu80R6+ueX+MAhMT0IUeNxbs4HB8iTMIrUF/yOhfAzKdQR
 y1et93ecOXaMHrfae7D5sKdBHROar9M8LaNMFcmytBj6FTn6h7HcgSnw==
X-Received: by 2002:a17:90b:4ad0:b0:3bb:734d:912f with SMTP id
 98e67ed59e1d1-3bbbb48b4b1mr19738120a91.15.1798604995611; 
 Tue, 29 Dec 2026 20:29:55 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9c4275ddbsm11561457a91.2.2026.12.29.20.29.55
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:29:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38acecf9349so3667473eec.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:29:54 -0800 (PST)
X-Received: by 2002:a05:693c:87cb:20b0:38c:910d:96c with SMTP id
 5a478bee46e88-38c911c4c8cmr25070567eec.3.1798604993912; 
 Tue, 29 Dec 2026 20:29:53 -0800 (PST)
X-Received: by 2002:a05:693c:87cb:20b0:38c:910d:96c with SMTP id
 5a478bee46e88-38c911c4c8cmr25070421eec.3.1798604989362; 
 Tue, 29 Dec 2026 20:29:49 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2c04302asm49716131eec.13.2026.12.29.20.29.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:29:48 -0800 (PST)
Message-ID: <15d08ffa-70b4-44b4-8d56-1620de23c15e@broadcom.com>
Date: Tue, 29 Dec 2026 20:29:48 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-2-florian.fainelli@broadcom.com>
 <179829396623.3112765.11967594456581136021@benettiengineering.com>
Content-Language: en-US
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <179829396623.3112765.11967594456581136021@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 01/23] package: prepare removal of
 <pkg>_DIR
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Florian Fainelli via buildroot <buildroot@buildroot.org>
Reply-To: Florian Fainelli <florian.fainelli@broadcom.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/26/2026 6:06 AM, Giulio Benetti wrote:
> Hi Florian,

Thanks for testing this patch by patch!

> 
>> +$(2)_TARGET_DIRCLEAN =		$$($(2)_BUILDDIR)/.stamp_dircleaned
> 
> I tried btop-dirclean with a buildroot-build directory inside a
> temporary package directory. After the full series only buildroot-build
> was removed. The extracted tree survives, so the next build can reuse
> stale sources. Keeping the package root for this stamp removed the whole
> directory in my test.

You're right. With this stamp in the build directory, dirclean could 
leave the extracted tree behind, so the next build could reuse stale 
sources. In v3 the stamp is back at $(2)_DIR/.stamp_dircleaned, as you 
suggested.

> 
>      $(2)_TARGET_DIRCLEAN = $$($(2)_DIR)/.stamp_dircleaned
> 
> On 02/23 (infra: introduce a global SRC_DIR variable)
> 
>> +SRC_DIR := $(BASE_DIR)/build
> 
> Could we introduce SRC_DIR before the stamp rules in 01/23? I applied
> the patches one by one. After 01/23, printvars had no SRC_DIR and the
> new pattern rules already used it. After 02/23 it expanded to
> output/build. Moving this assignment earlier would avoid depending on
> the intermediate make rules.

Yes. In v3 the SRC_DIR patch comes before the patches that use it. I 
checked that printvars shows SRC_DIR at each of those commits.

> 
> On 03/23 (package: fix <pkg>_SRCDIR and <pkg>_BUILDDIR values)
> 
>> +$(2)_SRCSUBDIR = $$($(2)_SRCDIR)/$$($(2)_SUBDIR)
> 
> libtool is a useful test for the order here. I ran libtool-extract after
> each of the first three patches. The first two put .stamp_extracted
> under libltdl. This one moves it back to the package root and triggers
> extraction again. Could we move the split between SRCDIR and SRCSUBDIR
> into the patch that changes the stamps?

Done as well. The "prepare removal of <pkg>_DIR" patch no longer exists 
on its own in v3. Its content is folded into the patch that moves the 
source-related stamp files to <pkg>_SRCDIR. I checked that libtool's 
.stamp_extracted stays at libtool-2.5.4/.stamp_extracted after each of 
the first patches, so it no longer moves under libltdl and back.
--
Florian

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
