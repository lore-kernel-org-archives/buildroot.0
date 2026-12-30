Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88765606A335
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 04:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=orUMhoe7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5E59A605E4;
	Wed, 30 Dec 2026 04:23:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pFUyWFbRYjwl; Wed, 30 Dec 2026 04:23:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 83AEC60678
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798604630;
	b=Tua9ieK+KOdH5pZHXttIIQYYSi9tyk6ZGJnpBgZjID8bXsVyS5wfH+s5xT/igzcmr5sB
	 oVrp/kSyCl9WDfeltFJ3aaLWxg5dPiLbWqlnNEhhn8vaq2w4Ub1iLnkYHS38FNfmNc4qC
	 uZGInkv46ADfcj8Cg79vPaSZoAw+wFAXBI44D5zCBRcTUrmZcUUeMni1sr75l1XJ9Wa7L
	 RvZ5En7Ok5fd7rs7tmq+2FEN9ZEwYTiwh05SggsZH3LX3YzkUKh55q7B5K1t4vvkVQYcM
	 TuoDzJS8su5LHLayytTX670FTGM4xo1CoASv3SeboO0s9zHD4wtzFfqywLoJ3k18k+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798604630;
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
	bh=y5d8nEOLMzXe253Z6GaLy9a8vqXITR78I0F4cpOVWPo=;
	b=JVUCkEPKRoBRuAyaQ1RVxiYfu7UPCEI+XTreJndFDsJzdhevBOColiMTzI2dZ3t3HUk/
	 9YIbwy+vrd470HUT5JgjHaWSbdusgnO5LU+J0cShsZKYhITo3lgRU/EngU/wJkYRuXU6R
	 OJC3KNeB62ih47cLAwYukjp5d9YVBHOv69Q08DFyktT1M+kYZkGNhwGSsM6YljzrAjH26
	 l5Fis2kJ8XTLNJMFLOOzaS9FvbvsNTPUhCb423UkowGn1DX4UHndJEbh7PJaTEOKw5qzJ
	 S1Upj2vGjmX6PjDMmOy8kcsY6l0u7cXeLOAf8XFycg6U5mRVcdel2pvjbGrNYgO/Xxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798604630;
	bh=y5d8nEOLMzXe253Z6GaLy9a8vqXITR78I0F4cpOVWPo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=orUMhoe70q+c7r0O6lOFZokSnwOfVbZLVMN5DCnHcUa5fmFLg2FHWbJ3pXTR2fP0m
	 LVx3xUpEU6q+qkiCa+aGHYrycIagqo70TeS6iRq/PH+sSXjEg56Z3Vn8h8tvqk75iG
	 Q0W5H27g4KlYWl4PZmyyDRdFBHxajgQg1YLsL3doxv/OgY/xNymQOORB8CTR1fNWAH
	 e0C55p1P8JeSNHkYRDQjrlyf4ni9Hnya8hNHlQhAhlOonAKJBu4ethha6bCUNt8XXt
	 EOjsjrGWOa4/P9CtVlmetwa8wL6o5q+fepSJIhj30DpTt15h5N6gbwdhdCzmk1F/xx
	 MraSu02YVncYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 83AEC60678;
	Wed, 30 Dec 2026 04:23:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CEAB23F3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:23:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C07C460678
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:23:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HW97N85jbnCS for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 04:23:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1C324605E4
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::464; helo=mail-pf1-x464.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pf1-x464.google.com (mail-pf1-x464.google.com
 [IPv6:2607:f8b0:4864:20::464])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1C324605E4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:23:47 +0000 (UTC)
Received: by mail-pf1-x464.google.com with SMTP id
 d2e1a72fcca58-8e23e2f6fb2so2867406b3a.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:23:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798604627; x=1799209427;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yXyF2k55Vfs9C97dhLEQq0uL4XObhwh6kq6tIBKRZrs=;
 b=NaJYxDFmy0JqTZ7x2UXWF92VWwuy1eq8GJFmGz+B6AzYFsuHhrtS3Fn485vvtp6AkJ
 Kqf5sMhp+lJGHY0KcSY2Vr8KEOEn4KqHYc5sggKdK3eFrVonyULox6G4QfKdbHXwQ69U
 aWjdtBTSHzPlr3IvmBVrs++r1FA/CBzIhQ3GJZ8Lf1OIa/vIlHRDLBIMLxqh8NAtxvbz
 P9DMxlr27DZn1HPXA+oSxizu25NaJn1QFEGet75FhiOcvMHJ1N+QkG86lPXJRUTKC1y3
 YORCZIuqc7SSdKeamks/Ui/GNP+IeitQS9TrPDw4wT/dFJnwVol+uyUFpcK/AP3X1YvF
 /Yqg==
X-Gm-Message-State: AB4q+uE3+g5j4KX0c6RJNW28JJklyfBjMz1yEqoqa3aIuj9gfUoUQnvn
 n9iB56dAWy2ptEKXKwKDsvwD3DHVInu2xDklAnHowXwgGa+gdnoHwRKAVm98dLYBhMQMJSK9OFO
 Uas9mKrUnTVY38KBOP82UhD4WCao2gMfrm/7OyZ090XRYhA0NxH9m5HrDRjkw/OIphRxh0PnWhy
 L00fzpZIq4kPtDA1oGjhHNPDgRfMO86ip7TBUNrZSqU6R8+ooAF+ika0FJKxY76gpHuzIgaCMhe
 bIC3Q3z9UfWYZFEQA==
X-Gm-Gg: AZFdTZfOE3hGY/0ziVzqJ8J6M7TPLPQx5DIRdMJE/Aj4mROI/D27gVzO9krHPTxX8Kn
 u/KlzdUDYxooExmXzsL/ak9JedC+hbobKdU57EO+pUYsW4og6s/hmjSg5y7hLWfv51Z3wDod63g
 0K8akv51GEwa2tHl88aZKNTENSB+nxj5BgHMYRDih+rH25YYvz4X73gW6XypxvUR4Cu2znMhzsF
 4RmXQJeZ5mblbQlGMPPOFRVBT8fQiIMgu8sS1tEfRHJ2jGHKyUTLYbVxcoUH/oYh/ctTPv0CSq2
 aPU6D3EfqNCWG/Xtgaepjn0a1jCCkt9SHVlnXjvRCanp/5wwdhg/6IoBU1sEVYA11bB+cep2/kG
 9UdnEMxPLC6Ggp1Bbu8XCDbh8uhb4gTWIUVhtDb4EUJmJmaidL33HdPPglYWJ82QfvzjyKsA1Bx
 zpxmyyemb9XLnpTaKTu7TFVPWj4KkIIi1ZUKL2U/ZsQ4An69dMBsvb2Q==
X-Received: by 2002:a17:90b:4ccb:b0:3b7:e613:3408 with SMTP id
 98e67ed59e1d1-3bbbaed235amr17394935a91.4.1798604626843; 
 Tue, 29 Dec 2026 20:23:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bc257c2021sm12997811a91.5.2026.12.29.20.23.46
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:23:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-33713e5e6daso418753eec.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:23:46 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id
 5a478bee46e88-38b27896b1dmr39996965eec.8.1798604625133; 
 Tue, 29 Dec 2026 20:23:45 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id
 5a478bee46e88-38b27896b1dmr39996930eec.8.1798604624488; 
 Tue, 29 Dec 2026 20:23:44 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1f6b7ad0sm69217181eec.12.2026.12.29.20.23.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:23:43 -0800 (PST)
Message-ID: <6f7e31ea-9e37-4b37-8fb4-4ff6c983d903@broadcom.com>
Date: Tue, 29 Dec 2026 20:23:43 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-24-florian.fainelli@broadcom.com>
 <179829401805.3112765.15786275978780980936@benettiengineering.com>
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
In-Reply-To: <179829401805.3112765.15786275978780980936@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 23/23] docs/manual: document out-of-tree
 package builds and the new srcdir variables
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/26/2026 6:06 AM, Giulio Benetti wrote:
> Hi Florian,
> 
>> +tree files (+BR2_LINUX_KERNEL_CUSTOM_DTS_PATH+) are used, or when
> 
> The implementation also creates the shadow when
> BR2_LINUX_KERNEL_CUSTOM_DTS_DIR alone is set. I tried that with a kernel
> override and LINUX_SRCDIR pointed at build/linux-custom-src. I'd name
> both options here so users copying a directory know why the build uses a
> shadow.

You're right, the code builds the shadow for 
BR2_LINUX_KERNEL_CUSTOM_DTS_DIR as well. The manual now names both 
options, and also says that the shadow lives in 
output/build/linux-custom-src/ and that $(LINUX_SRCDIR) points to it, so 
users who copy a directory know why the source path differs.
-- 
Florian

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
