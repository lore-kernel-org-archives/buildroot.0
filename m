Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D5A606A32C
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 10:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=THdRHZQJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ADF5A8536B;
	Thu,  3 Dec 2026 10:33:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pfFR-cIsOmEh; Thu,  3 Dec 2026 10:33:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AE1AD85168
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796294012;
	b=Uu1sBFSRZinUOn+B+Iz6PAhgYLMGratAgu6VToQif0uFZmbGhf/STbV6fGh13eoJdhgx
	 2BTsv6K6VhnfTgui9e63NMi3UIZMBA4zkPYIJNUKO4nZpgxxheF8gknNi24qskp3pbfrq
	 apPCZrukSlr+w557RsaYeVULzrlFlV62vbjo+u8Wy7y32rnGZmRUS5aWO7alqHuqnYl1D
	 trkBI2FwwY9bj1RaX+wtFyBhBFhWj9mqWEOvU7HlPYRVKpQ9YrIend8ZCrc/QPRGBP1Qg
	 6iKqOdWdPTLJHTsQeZeZIKxeBjq/219O2o1fP/YhThR69+47eo2N/4ofiguE6Wzae9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796294012;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 To:References:Content-Language:Autocrypt:In-Reply-To:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=p2ETzIDhJvaulNMGXE9xdhNf8EbHXNMjRS9DuP1SP70=;
	b=Ln/nU9UrBehmtRNztTtuTgyDBiqR/xdxycJ1uLHycLqXl2SlmF4fH8yITKxD2rG5a/S1
	 pXfYfJZ8juCqj3nlncQB6PO1Joghx+9pVTxjWBRQBJKPagE2hr9xGgH9SDYqWMkKuz7PG
	 rYZhytTK2iOLS0Mw+4nWoMPFN389x0hhOZqqSb6Bogu/jMkqiaZgfpdcP1fWCDFPXw93c
	 sbNPl/Gt2SjmI9Yve5Q8S6Hl66WvB9YG0QkiXNuWmUHr9tidHYw/K1wJtM6e0B9FbafL/
	 IGyk4eop7r7SYmEnI79S9bgvZDgLNbV/eZPXzSPVcrHyZDYb/gS8+oWsbKNXCEB4m3A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796294012;
	bh=p2ETzIDhJvaulNMGXE9xdhNf8EbHXNMjRS9DuP1SP70=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=THdRHZQJbFb4dSdNKcXA1up8LWSsWcqhEoL+iODyZJnLHL/P4pBfjxyy5K3bleUGu
	 JFcfy4fFzR3+R4YUw97de/njwrpupyqatce3q5Hh+kiAjyn3bbICPKnjK0x3cK52qA
	 XlUmLpk/A3cLGrTJVu2aRPlmvLEu8LSFO69Y2ixjaZC/0MM7gJ0U0gkhm4ugyMH7l/
	 o2irTmKXrNIjI+CGzAmnZgwVNGypXUtz2RkADWUGtkOrGBp9HmDM3OkNuZPiqiLhMZ
	 Ev1jsMKdwTYYnFgCwy9yVXbLzJPxsS6McWZvtH/4anuzaQaQbMBE2HhouLKoZZ7O8b
	 5PuueMcpLHDHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE1AD85168;
	Thu,  3 Dec 2026 10:33:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F44C40D
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 10:33:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 860BF40A30
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 10:33:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bTACbvWwI3-z for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 10:33:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3017640A2E
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3017640A2E
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 10:33:28 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso22730515e9.2
 for <buildroot@buildroot.org>; Thu, 03 Dec 2026 02:33:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294006; x=1796898806;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m7DRE8miWT29/doUqeksITVVJfqMx0sXoeyH0VsEMKo=;
 b=n/wvKcj+K+6w/RydeeTwr/LrUazC5Eaa7Kmx2u2m80VeYXUxl91RpfEfcZFYVMTdR0
 59HuTX6lNYMNFiCa/Az6ISIWjmAyRCc/LMsbVeyj37v7eFZWpN176w89jldT/DKJF8Dq
 +/YMRvoBPgaux3SBsSPwEu7fg3hB8Va+s2rv3Fm5661LERiym1wDDyPxGy1POkLlqWcU
 ROZ6DmKyxNonCZ3S4ywRXt6LBiUtfHPCxR3OR8DfxHbsBUUDdHLR81KjZ0DZhz572/4Z
 JA3RP0liHj6Oqr+30oNpOFFdHke3b7CsUMG9SMgd7qIzcpF9QMwHKhJhdltXQ8TVpArI
 Ry2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF0Z6swqgHCPxx13dsLgutclziaiYkrV5no4v+CzKT8PfVeaMXzfjF9ONuCj6NFbJZsDv9KSc/XijY=@buildroot.org
X-Gm-Message-State: APuU4Z/l+QiyKxmZUJJFCDBfez6yhyaVIScDy1dQeo2UiKR15/OpGVUT
 WI4ONbjsyzl1JuBcK6MqvgcNdwx+abR1RC5NudyyK13OR+GhzbQHXco9xxfyYaNOv5g=
X-Gm-Gg: AZFdTZfhGwbWq+dmpYh+aTRZfQAvDoP22xqNjG9ei/2REV1+OyYUjpyc+H0Ikv1XOVO
 hGcVbOZGWAdg0XPhhMiLhTSYdmsvtpUYT0rxtTKyuooYLJXrJHDQ0E7kJ8Q4q194Z7pLs1EcVrS
 o2st0TDqTzI0QsGCGX8iFeOYRYMjVTXBlomKoHMKEh0SqQDrVYSD0J+VNAC7XxpuA7y56c0hcV1
 3UU6ViKC5TIuK7BNMKgWtg7wlX9B+sXrpvF7BvxUzDe/U4KMxRv04IUTZqazOnrA/3J99EEanwB
 H1Os9K4N7u/zICTkiCayf3074j5O6HJhlNaqVu1IdusTOurCf5a8WAFHiHE/chXaUjSfBo8r5zb
 NkD9OkvRSL0Coj/yqJVCdFxHe+VEUuCDZGl3eZDHJobJ73iOKe3hfngXP1n22NfNPVjTHhDMwmC
 wEeovMH1Ciflsk0nzbZAIr4JbHh0TTiLMWmhWRQZrh/TCyarKaUIhoptx5DjcLkEb4H0ZRTcsk3
 VkcpkQvV5dppfQBDeLNv9u0k0Q7wj8oCHeiLMOhxpmeAob6p4SqeQeQTJhJd5dFJ6AnJ7PWw9XI
 8Dt0b7wyNHSduxiQRm1lnEhx8XL8kSY=
X-Received: by 2002:a05:600c:3b88:b0:4a2:191f:7cbd with SMTP id
 5b1f17b1804b1-4bb888078a8mr924195095e9.11.1796294006130; 
 Thu, 03 Dec 2026 02:33:26 -0800 (PST)
Received: from [10.140.0.3] ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0030c6fsm70078225e9.2.2026.12.03.02.33.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:33:25 -0800 (PST)
Message-ID: <e2612892-ac38-4427-81b7-8e9c9f8d790d@mind.be>
Date: Thu, 3 Dec 2026 11:33:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
References: <20261201023618.1875364-1-james.hilliard1@gmail.com>
Content-Language: en-US
Autocrypt: addr=raphael.melotte@mind.be; keydata=
 xsBNBF9jhjsBCACmkrLRBR22D1FiSlmQGKiSPPLY0lAYe6/DnBT7OsgiGIOWqmQL1ryGJmxI
 9PDMDGEBngJ6RyrsVlREt7ugoBEg75CrtYwXdTCB40fEPweceHtWwAQoOS3MDgFhdvd6uZvl
 YWenR6RcbCo/LZaV/novslE1eCnADNChMOkp8jTAA0K2jIlEYexrzO+G3CcrKmo6naVxn56r
 dn0kLnff4f/wvj+1l+J7m6GVL/8ckQ8fVQagLxQ5LHoxhIcOxKH1IEzf+gri/e+16gka7bWE
 4QUCEeGo/pBYysLinUP/6ArAmWoZXfGH3S0HiLBc/Yf4klnJ1nd6vZmxYKppOmy814+tABEB
 AAHNK1JhcGhhw6tsIE3DqWxvdHRlIDxyYXBoYWVsLm1lbG90dGVAbWluZC5iZT7CwJQEEwEI
 AD4CGwMFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQSjAZBvHnwkHJEj52rDTCsxdUfmrAUC
 ak+EAAUJDM0xRQAKCRDDTCsxdUfmrAq+B/9jCJC+OUOxt3t4W/Iorf6qbMWf2LyX9fnhCwfJ
 j4D2n9sZZZQzhQWvbgadZdfRigt6G0CXbQeomPRpSqjiI03ZK949++CXnaOY8eUkyO9a+LcK
 ldAg0Tnn6b8Ctzmz26Ad92fgjXHGApyWlA8eOdlJq7v2QitsETy2WfW/W+OUU83eDpdE6x9k
 xQKWiCoxYEpRqBYrKY5gFS7gMC2SzjBoscuY2XZHpdWeTWjgJkPyJrsAsgL1m2Tqr1YFp0Sr
 A5oZDtUbL1pr/ds7s4t/hpnjFlFaVFmOsb43MeXV8fb8SVYEzKzYKY5Tf6oRgwiWVR6QphOl
 V0oUMxLmLT+TifE0zjgEak+FQBIKKwYBBAGXVQEFAQEHQBGpVdJ784oGuZ9UHdNMBh+D3Wxx
 Tuhm2m4PM12o6UluAwEIB8LAfAQYAQgAJhYhBKMBkG8efCQckSPnasNMKzF1R+asBQJqT4VA
 AhsMBQkB4TOAAAoJEMNMKzF1R+as9sAH/0u4E/aKnSsc2k82/mWbgEVhVtPuKHxF5vwbWEz2
 CcPluDN2VruhYXaEMhn6iIGHaiajq4/6vytdJowQZ4s1vlP4Jea5/iuIJOvQo9pKI1V2/l3S
 Ji1o934tEkF6F4wV2tLiPW19Iq0Rtgi0hlrdQfw9Iqx4Y1L8zH7iXNHdHQdEkzdg9f6o6Vn+
 e8MaeJfN31TxQEJWyJjRYa0mlWOLwmlUz14EYNgnXhv/hKHdBdyJ/9f6HWn6ZBRHQiS3+Tx6
 kt2XcCDBF9w5QI2xoVTyCUchbN7vSiEx8H5vhl5Pwjf9Jzw5ts5XsCZnWZEAVCyNjTb+UwfO
 37Y2HGJAe9GA0kM=
In-Reply-To: <20261201023618.1875364-1-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH 1/2] package/python-botocore: bump to
 version 1.44.15
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?B?UmFwaGHDq2wgTcOpbG90dGU=?= <raphael.melotte@mind.be>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMS8yNiAzOjM2IEFNLCBKYW1lcyBIaWxsaWFyZCB3cm90ZToKPiBTaWduZWQtb2ZmLWJ5
OiBKYW1lcyBIaWxsaWFyZCA8amFtZXMuaGlsbGlhcmQxQGdtYWlsLmNvbT4KClJldmlld2VkLWJ5
OiBSYXBoYcOrbCBNw6lsb3R0ZSA8cmFwaGFlbC5tZWxvdHRlQG1pbmQuYmU+Cgo+IC0tLQo+ICAg
cGFja2FnZS9weXRob24tYm90b2NvcmUvcHl0aG9uLWJvdG9jb3JlLmhhc2ggfCA0ICsrLS0KPiAg
IHBhY2thZ2UvcHl0aG9uLWJvdG9jb3JlL3B5dGhvbi1ib3RvY29yZS5tayAgIHwgNCArKy0tCj4g
ICAyIGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPiAKPiBk
aWZmIC0tZ2l0IGEvcGFja2FnZS9weXRob24tYm90b2NvcmUvcHl0aG9uLWJvdG9jb3JlLmhhc2gg
Yi9wYWNrYWdlL3B5dGhvbi1ib3RvY29yZS9weXRob24tYm90b2NvcmUuaGFzaAo+IGluZGV4IGQy
MGFhOTU1NTcuLjE2OTFiNzg1M2MgMTAwNjQ0Cj4gLS0tIGEvcGFja2FnZS9weXRob24tYm90b2Nv
cmUvcHl0aG9uLWJvdG9jb3JlLmhhc2gKPiArKysgYi9wYWNrYWdlL3B5dGhvbi1ib3RvY29yZS9w
eXRob24tYm90b2NvcmUuaGFzaAo+IEBAIC0xLDYgKzEsNiBAQAo+ICAgIyBtZDUsIHNoYTI1NiBm
cm9tIGh0dHBzOi8vcHlwaS5vcmcvcHlwaS9ib3RvY29yZS9qc29uCj4gLW1kNSAgMzkyZDM2N2Nh
ODE5YjIzNmVmMGE5YjAzZDYyMTIzNGQgIGJvdG9jb3JlLTEuNDMuMTI1LnRhci5nego+IC1zaGEy
NTYgIGUzYWU1ZWJiZmE4MDMzMDE1OTU4YTljYjE2Y2VmNjdhMDU5MjkwMmNhOGFmYjQ2ZWYwNmU4
YWU3NzQ3NTE4M2YgIGJvdG9jb3JlLTEuNDMuMTI1LnRhci5nego+ICttZDUgIGM0ZGRhN2NkZDUw
NzU0MzMzNjY5OGEyMDg3YzU4M2NhICBib3RvY29yZS0xLjQ0LjE1LnRhci5nego+ICtzaGEyNTYg
IDYwYTliNDgyZjBhNGJhNjYyZmI5ZjMzZmQ1YWNlM2U1OWVmM2FlNjA0NmZkNjAyMDI1MDgzNzU1
NGUzZGJhZmEgIGJvdG9jb3JlLTEuNDQuMTUudGFyLmd6Cj4gICAjIExvY2FsbHkgY29tcHV0ZWQg
c2hhMjU2IGNoZWNrc3Vtcwo+ICAgc2hhMjU2ICAwZDU0MmUwYzg4MDRlMzlhYTdmMzdlYjAwZGE1
YTc2MjE0OWRjNjgyZDc4Mjk0NTEyODdlMTFiOTM4ZTk0NTk0ICBMSUNFTlNFLnR4dAo+ICAgc2hh
MjU2ICBjZmM3NzQ5Yjk2ZjYzYmQzMWMzYzQyYjVjNDcxYmY3NTY4MTQwNTNlODQ3YzEwZjNlYjAw
MzQxN2JjNTIzZDMwICB0ZXN0cy91bml0L2F1dGgvYXdzNF90ZXN0c3VpdGUvTElDRU5TRQo+IGRp
ZmYgLS1naXQgYS9wYWNrYWdlL3B5dGhvbi1ib3RvY29yZS9weXRob24tYm90b2NvcmUubWsgYi9w
YWNrYWdlL3B5dGhvbi1ib3RvY29yZS9weXRob24tYm90b2NvcmUubWsKPiBpbmRleCBlZmY2MGY5
YTZjLi42ZDZhZjZlNmE1IDEwMDY0NAo+IC0tLSBhL3BhY2thZ2UvcHl0aG9uLWJvdG9jb3JlL3B5
dGhvbi1ib3RvY29yZS5tawo+ICsrKyBiL3BhY2thZ2UvcHl0aG9uLWJvdG9jb3JlL3B5dGhvbi1i
b3RvY29yZS5tawo+IEBAIC00LDkgKzQsOSBAQAo+ICAgIwo+ICAgIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMKPiAgIAo+IC1QWVRIT05fQk9UT0NPUkVfVkVSU0lPTiA9IDEuNDMuMTI1Cj4gK1BZVEhP
Tl9CT1RPQ09SRV9WRVJTSU9OID0gMS40NC4xNQo+ICAgUFlUSE9OX0JPVE9DT1JFX1NPVVJDRSA9
IGJvdG9jb3JlLSQoUFlUSE9OX0JPVE9DT1JFX1ZFUlNJT04pLnRhci5nego+IC1QWVRIT05fQk9U
T0NPUkVfU0lURSA9IGh0dHBzOi8vZmlsZXMucHl0aG9uaG9zdGVkLm9yZy9wYWNrYWdlcy9hZC81
Ny82ZDYzODYxNGM5NDBjNzNhNzUwYjhhNDIwMzk4OWIzZWRiZGU1ZmY3ZjgzY2Q5MDMxZTY1Y2I5
N2Q2OWIKPiArUFlUSE9OX0JPVE9DT1JFX1NJVEUgPSBodHRwczovL2ZpbGVzLnB5dGhvbmhvc3Rl
ZC5vcmcvcGFja2FnZXMvMGYvM2EvYmRjZmEyNDUxMGUwOTI4ZmQ5Y2IxNTRhYWRiODVhMTEzYTgw
ZTNiNjZkNTM3ZWZlMTM0ZWNmMWUwMTFlCj4gICBQWVRIT05fQk9UT0NPUkVfU0VUVVBfVFlQRSA9
IHNldHVwdG9vbHMKPiAgIFBZVEhPTl9CT1RPQ09SRV9MSUNFTlNFID0gQXBhY2hlLTIuMAo+ICAg
UFlUSE9OX0JPVE9DT1JFX0xJQ0VOU0VfRklMRVMgPSBMSUNFTlNFLnR4dCB0ZXN0cy91bml0L2F1
dGgvYXdzNF90ZXN0c3VpdGUvTElDRU5TRQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRy
b290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWls
ZHJvb3QK
