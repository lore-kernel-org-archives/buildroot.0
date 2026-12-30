Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26418606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 04:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cV+hR3lj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFC6A402F3;
	Wed, 30 Dec 2026 04:13:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JBSfr5h-K_LW; Wed, 30 Dec 2026 04:13:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E91D940352
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798604014;
	b=lHOGMmVuUS2rERycsFIbemTUkwXo2GRmi40yiblSTV6ZOkq55z33gr2n4pUSoA5ptJoQ
	 SUZ2Bh2OApy2z2RI3NPrBgFsKfwYX5bAngVeZ+kGBKBWzyFLF6T3K7KwpFunp/9EV2mOV
	 CO+mYQFfWrlAUrLzvHqXU3KvDHUGeg3b9mzj6c/8L7O7c7Lcwbu53uiforHOYK74WSLM1
	 Ds+Z3birlnqg5bkEcwsqjrjfr3Dnax/w1M/EojO46yagamqxLCVeSQtqzk/Vwx/Eb6I7j
	 9k41fEbql6Z4Rl5S36pcO5qcVbG00GcnEc5kAYjLH20maICr1e+TwFDn1G7fg+7Vz2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798604014;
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
	bh=BUpEyuYJr7mYo/RfLbwtYMMn9cT/yAvub6v/txaLx8Y=;
	b=QNC5K8BItXxSF8tDyMgnMDSjcKwpzyNkad3YZTG/BDvoYLyF2qZlQoaaVTpdCAEMClFN
	 TZeWr4kjhxGUti/H4whahCYb38z7BI2zkWTL5xf71vzpXnqRWTG0RnqgIgEdh5ZXNj/uw
	 PgDtj3XlBX9c2EHBPbjFedQu0gnccZDIYcq6Chdl0dLtrMnmiOWgT6GbBoqLQm0+YA0t2
	 vHoMUSnJo2G8d26/45b+WMB7ytJ6mDkOl+32FSWdIATNrsj6DKPM9izDARtXXqgRbQE+W
	 6mVcg5K+pCOvAS70rty4cweEs/orAsHoo2wShlnGGZAev3l5YSWEcMSQJ2PTxkn202A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798604014;
	bh=BUpEyuYJr7mYo/RfLbwtYMMn9cT/yAvub6v/txaLx8Y=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cV+hR3ljDq1C72C6JDhTOPtWGBAwYXoXvZPyV7YqTszX8zz+V8f7k8mhycZ0Po1wm
	 Hubu8p6qBbV5EDu+mNPWcPWa1Oo74cqlcKarpqm/TPzhzV0N9aljZ2An4R5r9iCQIe
	 harOzqsEVMbyq6oA4CgxmwJdSYltE5m028ZxT4k18SYqS/RqBo3/kSrFK8Yb1qB6DE
	 muVa39ayv0SukSKTSglwPhkMQfNvGlpahWZ5BmOK1v2u+KiQCUv4+Bc2MI9y25wAlY
	 1axoRWe70NVoZ3HJEwACyTwEqYbrVEv9jzIywYDucKdIDe4O5dv3gCq1HAeSsLxTLL
	 bJsx6bnbm50/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E91D940352;
	Wed, 30 Dec 2026 04:13:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 585651A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:13:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3E4A860681
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:13:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lZZFFNJ3T-Kg for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 04:13:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 798A360678
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1062; helo=mail-pj1-x1062.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pj1-x1062.google.com (mail-pj1-x1062.google.com
 [IPv6:2607:f8b0:4864:20::1062])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 798A360678
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:13:30 +0000 (UTC)
Received: by mail-pj1-x1062.google.com with SMTP id
 98e67ed59e1d1-3b9c0600071so4477034a91.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:13:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798604010; x=1799208810;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bu/oKUa99A+4GSM/juqmmoz8qhcK7/7j0uJziT0n05k=;
 b=UpKZRM8Gu5XCpB+vPw9uCPb9NkiU+Tgd3SWzDiSu9YOvDLN+c7oBMrpf4dnKRBsAol
 f+zhyVd5UzbZODDUF4OK3yclxF/Mzw2Hpozd6+TrmD+Ycgg5O0++/wO6BGrGYdIzn1Hw
 MI3fOu/zVZ4y6R3riLv6+sbFTtc36dRv7KP6C2gbv4Ur9saoAQse9YQ4m0VRq5W1ysbD
 G7Rc2u6jnXmR7wdAdLIL61T6bPmYVzwbWgEveKnFCim3CzuGL/tOBNGJeG0ykNjG/VbA
 fFXfng2CCZWTqJTP1Di+AO52190VO3IEADFFFXc/xT0S2q4xTd3rwW/MgyOncdFMnsAl
 yE3A==
X-Gm-Message-State: AB4q+uE7zGeBfAEAQZDVdjGcOtmTb4dgqmIiW/o8ax6mlBPwtvBT1kcZ
 tghdUrq4ifSpMlJwXlvyyO+t61cu8ZTva7PN0/WycPFj+QyKAmA4P+wmCmBNnKKexoeuJK685J7
 iCJKcbPAfC+ItmdGVe7CUweJ9tIIQR1H5E7qMKpb5PscIinzw3VA+Nk9uBvQ5ft34R3UUZXQZgs
 sEFXz0g19IHXhh1fWpcxdgeIQbgfGXwkB37jb4Sdj5PfbLzCrbsK1qmZNgpuaTTX11V0MW5acw7
 UYcCL/wa8AZlfa+wQ==
X-Gm-Gg: AZFdTZe42MB7Yn9Mj4HqkjxKFX5spzfO7yeuhs0nbfYUGIlCf2EloVtUdGK/G9ZgdLy
 ROdVJ5faxLi6o3hMAfVw6FBDmU89AVl1pX50WJQQ5N71vMNLaZjVw5J7nSZ2lyxhOccuI8yQAtH
 5oEQYCY1mMv2oCHnn4Ilv8CUF5tZuuFzZk5pin45NUMNMWICKpyrx2JFYuIEyMcikEjeShis8kX
 mRYgsqqPCWRmhYDcoVTq/P3+lFSSbTcaS0y/YMR1PMEqfmXGJYaVh9Da7chiUmzzVBOXiWN6yNt
 vM3Gz9aQp/4lbu9vAv3o7mxtFVWsZNglqL/eqyzSJwpuQOzh5ECSwvmsK3svOp8EmkMMxVq//HB
 xB/bDII6uhqlG/I0MIRisx2lczFRxo/CQtQBYTePPyULDqjj3oBjhgmpzSaycbJEaSHiWScyfwT
 qFZPjMu0UIxvLBFfoZ18zVeGqzrkTyYagyaJDYytb+xcbDPZzVdAY=
X-Received: by 2002:a17:90b:390e:b0:3bc:39dd:af68 with SMTP id
 98e67ed59e1d1-3bc39ddb641mr11834638a91.24.1798604010058; 
 Tue, 29 Dec 2026 20:13:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bc2b8f716fsm12805342a91.8.2026.12.29.20.13.29
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:13:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38aad61c18cso23434720eec.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:13:29 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id
 5a478bee46e88-38b2790fdcemr38734810eec.16.1798604008489; 
 Tue, 29 Dec 2026 20:13:28 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id
 5a478bee46e88-38b2790fdcemr38734765eec.16.1798604007708; 
 Tue, 29 Dec 2026 20:13:27 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm82655318eec.15.2026.12.29.20.13.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:13:27 -0800 (PST)
Message-ID: <3573061b-4344-4661-ab1c-b13969176802@broadcom.com>
Date: Tue, 29 Dec 2026 20:13:26 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-19-florian.fainelli@broadcom.com>
 <179829401504.3112765.16388592451601352961@benettiengineering.com>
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
In-Reply-To: <179829401504.3112765.16388592451601352961@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 18/23] infra/autotools: warn for package
 that autoreconf without libtool patch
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi8yNi8yMDI2IDY6MDYgQU0sIEdpdWxpbyBCZW5ldHRpIHdyb3RlOgo+IEhpIEZsb3Jp
YW4sCj4gCj4+ICtpZmVxICgkJCgkKDIpX0FVVE9SRUNPTkYpLSQkKCQoMilfTElCVE9PTF9QQVRD
SCksWUVTLU5PKQo+IAo+IFRoZSBjaGVjayBydW5zIGJlZm9yZSBob3N0IGRlZmF1bHRzIGFyZSBp
bmhlcml0ZWQuIEkgcGFzc2VkCj4gSE9TVF9NNF9BVVRPUkVDT05GPVlFUyBhbmQgTTRfTElCVE9P
TF9QQVRDSD1OTy4gVGhlIHJlc3VsdGluZyBob3N0Cj4gdmFsdWVzIHdlcmUgWUVTIGFuZCBOTyBi
dXQgbWFrZSBjb250aW51ZWQuIFRoZSBlcXVpdmFsZW50IGV4cGxpY2l0IHBhaXIKPiBvbiBmYnYg
c3RvcHBlZCBtYWtlLgoKR29vZCBjYXRjaCwgdGhhbmtzLiBUaGUgY2hlY2sgZGlkIHJ1biBiZWZv
cmUgdGhlIGhvc3QgZGVmYXVsdHMgd2VyZSAKaW5oZXJpdGVkLCBzbyBIT1NUX000X0FVVE9SRUNP
TkY9WUVTIHdpdGggTTRfTElCVE9PTF9QQVRDSD1OTyBzbGlwcGVkIAp0aHJvdWdoLiBJIG1vdmVk
IGl0IHJpZ2h0IGJlZm9yZSB0aGUgQVVUT1BPSU5UIGRlZmF1bHRzIGFzIHlvdSAKc3VnZ2VzdGVk
LiBJdCBub3cgc3RvcHMgbWFrZSBmb3IgYm90aCB0aGUgaG9zdC1tNCBhbmQgZmJ2IGNhc2VzLgoK
PiAKPiBJIG1vdmVkIHRoZSBjaGVjayBpbW1lZGlhdGVseSBiZWZvcmUgaWZuZGVmICQoMilfQVVU
T1BPSU5ULCBhZnRlciBib3RoCj4gZGVmYXVsdHMgYXJlIHJlc29sdmVkLiBJdCBjYXVnaHQgdGhl
IGhvc3QgY2FzZSB0aGVyZSB0b28uIFRoZSBzdWJqZWN0Cj4gc2F5cyDigJx3YXJu4oCdIGJ1dCB0
aGUgY29kZSB1c2VzICQoZXJyb3IpLiBTaG91bGQgdGhpcyBzdG9wIGV2ZXJ5IGJ1aWxkPwoKClll
cywgdGhpcyBpcyBtZWFudCB0byBzdG9wIHRoZSBidWlsZC4gU2luY2UgdGhlIHByZXZpb3VzIHBh
dGNoLCBhbnkgCmF1dG9yZWNvbmYtZWQgcGFja2FnZSBnZXRzIHRoZSBwYXRjaGVkIGxpYnRvb2wg
ZnJvbSBob3N0LWxpYnRvb2wsIHNvIApMSUJUT09MX1BBVENIID0gTk8gY29tYmluZWQgd2l0aCBB
VVRPUkVDT05GID0gWUVTIGlzIGEgcGFja2FnaW5nIAptaXN0YWtlLCBhbmQgbm90aGluZyBpbiB0
aGUgdHJlZSBkb2VzIGl0IHRvZGF5LiBUaGUgc3ViamVjdCB3YXMgCm1pc2xlYWRpbmcsIHNvIEkg
cmVuYW1lZCBpdCB0byAiZXJyb3Igb3V0IiBhbmQgdXBkYXRlZCB0aGUgY29tbWl0IGxvZy4KLS0g
CkZsb3JpYW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9s
aXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
