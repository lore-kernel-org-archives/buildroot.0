Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746C1606A32C
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 10:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VJOmVNks
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4741C612CE;
	Thu,  3 Dec 2026 10:33:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AaGGhQ8ailoe; Thu,  3 Dec 2026 10:33:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4C5C461035
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796294023;
	b=UFAdMCbcf+VPfXAF+FhQLnFVHcmxc1QvhEfy6t31zA+1qrIML1JAptup3eg2EttXUPVQ
	 7hhbNdmsotsjOfe3WndrwYT/4OgE1lzPeOmXl2+DUqpoSB/T36OMgVlywX1Hn4/avQgoB
	 a2yBSmeynM3jFGe31cRizC5iw/03JBV1+PgQihfKqOVwO7LKmw4q37LTQZOvmeYiNiQWh
	 S5UWWYK0f8cZN6eXL/SLJBStPrZkYmIlczBLKSR8fRc/5sf06K0zYDNb1SrSNXTx4ylRJ
	 ST+oycj/9eS3Y7zu5Az687J7sDZNAKeoFsOP7XQHcd3OAEyk66qh3riN3L2uwndhovQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796294023;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 To:References:Content-Language:Autocrypt:In-Reply-To:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=nHKLzINqYV7wOWcdxkDIoaHKcnOSWIefmyv7IfFyOps=;
	b=Oi3ZER2801tzyDbD+jxtcEcb98jNPxABjcJbi059+SpRfWmxZsXU5DJxTyRTE0Z2JFC0
	 9DXYI7cMRl1XMiNPw/Bep6ZeIlglVPaUVXe2b5vq8ERqeJs5k3HRqgN3UlD7ATauOFf2w
	 AMptn3rLXSVk2S6jiJuZv4TpwDLtwcFF5Hmo+izZc2LpJGROgE0F1rIYkdmr69bnNY+0H
	 YvZ/EGTUb7V2mRdmiqK8RznKCPnN3f6XHLKb3uEe2OyfGUP0lZiUE0j6MGY/CiAHibZUS
	 eKhQ8QF91btiNPWRMaopNuV2ohez1DeHKCNvPWwpVwJmwK7+mucSV6wUU9AMtCHocTg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796294023;
	bh=nHKLzINqYV7wOWcdxkDIoaHKcnOSWIefmyv7IfFyOps=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=VJOmVNksu1KahZ9ZBSMMagqjWVQIxE8AQwbzJvUK1Kdoa8AcxmVoYzBys9zOh0tB5
	 KMWW5HVuCour9FfiPvDYG3NxvhkNQWu79z3UjmQBcjsSfMDuvulFGdDeiI5RIYvzJJ
	 e25NSSrNsWDam4gOE1ffa2YKkwQ1BmRGp8sE9u1ES5xT0bi0pu7ThuZfvqJOMtMg5/
	 6QMQigCBWR9T7Jqq0AfbxiU1WEotgd68jjCIxoSjiK6yIlUg0veyRqVsPJ67JXrbmz
	 y8OXJT3UgXhc5FEcjYmi6FCapPoFN9CJn+cmpNHEJ1DMnfssdDe8txnbbF6UAgGmzX
	 XJp7A5wxwfBwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C5C461035;
	Thu,  3 Dec 2026 10:33:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 915A540D
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 10:33:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7784061035
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 10:33:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DRzAQECsJqsg for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 10:33:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CA39D60F1C
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CA39D60F1C
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 10:33:39 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso12389583f8f.0
 for <buildroot@buildroot.org>; Thu, 03 Dec 2026 02:33:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294017; x=1796898817;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zfmNYlGS0Y2u7KshwMFfrgzxPB2onS4kP7yhIK3LYYE=;
 b=lWcWTctNVsXvmdDMMzMn8HND9iBKr0Eb1+pV8EgW+UEYAbKcxyuVyMqpGn5/OvShS/
 ZRiGVzEmuFsFogZNN89pGGoKPGsAyjGULyeq6rt0rGGRYXlqn720ela3lf/CsQINffkQ
 XPIti9x2YzSp2x6fNi0hrsP8pchxiDHUyNSgbL7sQsjTOQGQdz8zuZmKfWZoS7bqVK/6
 A/1h0fA+qTLobzf1yK/I6rq2fSd0lxFSsXh2YIbTpaXrxkWFCxSuVc7dg1PQXRAw3jMf
 UENVAGfLy4khjlIH21CI1hBGfIeQ1i3PdLI1jOL39D60gDrmsOcFYq1vLBRuti3ca+20
 BVEg==
X-Forwarded-Encrypted: i=1;
 AL+hErHNa0JRg6bcTtzQ6JncX8fHrwn9+p+avrtW/mrExga9IgevPJSSNnHUWGEDbceGABMrSaYvFLi0Vh8=@buildroot.org
X-Gm-Message-State: APuU4Z9nafR4EVgQbArQ0NeZsP3pCFuyqmBWL+Oio4ijJ0WqYR1G0pCl
 9kLq73b6l3rTtxKJnAgkwJR9b6XMeKgvTDMJFeMYepEeMdvrubC0UbiaTF3TbxLtZ3M=
X-Gm-Gg: AZFdTZc4klhmhPPs1ub2+Iu5eGDfGY93wJN+ztJVLtU9aKhr1bs9DNCEmG0y3E+OqMY
 OFLQEZdXnyw5oBJ8DtRtntKGURuJ2sYR8eY5OWZ21m3X+esjCpQUJ/08PrcV421fr3ZzFrH/9s0
 LZz6cdBGw/dkKFDepYzUeT9MEpEPLDbtS6zMavaNiaXI8Q5sTbJ4WlklJeg72Z9WJ4/dkEpgWQr
 6qv34OiyWnNsuiPLDiLchdN0W9UP+Cbbs4+xUwFzqc41X0ZR0nm2pZFuz/uc5LHYi7AfQHeIVRM
 qWjnbzSx+C7R2ruH7j0l736ai3aMgT/FpFDfroUCMfBp5LXkxQsHZri8V1UyYqHo6ST5Xoo/z7+
 yIrAxMHRzZ2HG9MS71GVDW0S/ZwEOC9sseRk+LOhnatdC397AGCkMcUAuuQ4soJWPucQ/xqqmQ3
 /4eMYeiwJBUIe7CLsfeYq+UpNsMXVI/thfy406O2uy8PzxB1v/RS/XLWqsg2pCNkl7fgOpvN9tn
 S5985o9XyvcHP7azxWUVdEWm0vWOlEiMS87ZwJmjuoQMB88FjeQB4GJGSXQH7RkJt6X6FCQIIGz
 np6sgN99mxNw75UjXl7nTRcoiGpfQWg=
X-Received: by 2002:a5d:5308:0:b0:48c:67d6:a87a with SMTP id
 ffacd0b85a97d-4abb36786femr69887609f8f.32.1796294017448; 
 Thu, 03 Dec 2026 02:33:37 -0800 (PST)
Received: from [10.140.0.3] ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b5f6sm77746800f8f.34.2026.12.03.02.33.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:33:37 -0800 (PST)
Message-ID: <01e5df37-f7e3-4354-9c7f-b42369621e19@mind.be>
Date: Thu, 3 Dec 2026 11:33:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
References: <20261201023618.1875364-1-james.hilliard1@gmail.com>
 <20261201023618.1875364-2-james.hilliard1@gmail.com>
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
In-Reply-To: <20261201023618.1875364-2-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH 2/2] package/python-boto3: bump to version
 1.44.15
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMS8yNiAzOjM2IEFNLCBKYW1lcyBIaWxsaWFyZCB3cm90ZToKPiBTaWduZWQtb2ZmLWJ5
OiBKYW1lcyBIaWxsaWFyZCA8amFtZXMuaGlsbGlhcmQxQGdtYWlsLmNvbT4KClJldmlld2VkLWJ5
OiBSYXBoYcOrbCBNw6lsb3R0ZSA8cmFwaGFlbC5tZWxvdHRlQG1pbmQuYmU+Cgo+IC0tLQo+ICAg
cGFja2FnZS9weXRob24tYm90bzMvcHl0aG9uLWJvdG8zLmhhc2ggfCA0ICsrLS0KPiAgIHBhY2th
Z2UvcHl0aG9uLWJvdG8zL3B5dGhvbi1ib3RvMy5tayAgIHwgNCArKy0tCj4gICAyIGZpbGVzIGNo
YW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEv
cGFja2FnZS9weXRob24tYm90bzMvcHl0aG9uLWJvdG8zLmhhc2ggYi9wYWNrYWdlL3B5dGhvbi1i
b3RvMy9weXRob24tYm90bzMuaGFzaAo+IGluZGV4IGNiNWZmYTFmNWUuLjY4N2Y5OWMyMDUgMTAw
NjQ0Cj4gLS0tIGEvcGFja2FnZS9weXRob24tYm90bzMvcHl0aG9uLWJvdG8zLmhhc2gKPiArKysg
Yi9wYWNrYWdlL3B5dGhvbi1ib3RvMy9weXRob24tYm90bzMuaGFzaAo+IEBAIC0xLDUgKzEsNSBA
QAo+ICAgIyBtZDUsIHNoYTI1NiBmcm9tIGh0dHBzOi8vcHlwaS5vcmcvcHlwaS9ib3RvMy9qc29u
Cj4gLW1kNSAgMTk0ZmY0NmZlODYxNmZiZjdkMGM1ZTk2YmFhNzVhMGIgIGJvdG8zLTEuNDMuMTI1
LnRhci5nego+IC1zaGEyNTYgIDVhNjM1YTBmYmJkNTFmMzE5ZTQ2NWI4MDljZjA0MzY2ODcwNWRl
ZmJiOWRkZGFmMjZhZTY2NzQ3ZjcwYjJhNDkgIGJvdG8zLTEuNDMuMTI1LnRhci5nego+ICttZDUg
IDVhZTg0NzU4ODRkODY1ZGI5NmMxZGM2ZGFkZTg5MjRlICBib3RvMy0xLjQ0LjE1LnRhci5nego+
ICtzaGEyNTYgIDU3OGY2ZjNjNmZhMjQwYWI4MjI5NzhlMTA4MjQ2NDM0MDdlMThmNWU4Y2Q4OGQ3
ZGVjMDg3MmZjMzdlOWE1ZDkgIGJvdG8zLTEuNDQuMTUudGFyLmd6Cj4gICAjIExvY2FsbHkgY29t
cHV0ZWQgc2hhMjU2IGNoZWNrc3Vtcwo+ICAgc2hhMjU2ICAwZDU0MmUwYzg4MDRlMzlhYTdmMzdl
YjAwZGE1YTc2MjE0OWRjNjgyZDc4Mjk0NTEyODdlMTFiOTM4ZTk0NTk0ICBMSUNFTlNFCj4gZGlm
ZiAtLWdpdCBhL3BhY2thZ2UvcHl0aG9uLWJvdG8zL3B5dGhvbi1ib3RvMy5tayBiL3BhY2thZ2Uv
cHl0aG9uLWJvdG8zL3B5dGhvbi1ib3RvMy5tawo+IGluZGV4IDNiZDRiODcyOGMuLjU2ZTU0ZGM0
YzQgMTAwNjQ0Cj4gLS0tIGEvcGFja2FnZS9weXRob24tYm90bzMvcHl0aG9uLWJvdG8zLm1rCj4g
KysrIGIvcGFja2FnZS9weXRob24tYm90bzMvcHl0aG9uLWJvdG8zLm1rCj4gQEAgLTQsOSArNCw5
IEBACj4gICAjCj4gICAjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIwo+ICAgCj4gLVBZVEhPTl9CT1RP
M19WRVJTSU9OID0gMS40My4xMjUKPiArUFlUSE9OX0JPVE8zX1ZFUlNJT04gPSAxLjQ0LjE1Cj4g
ICBQWVRIT05fQk9UTzNfU09VUkNFID0gYm90bzMtJChQWVRIT05fQk9UTzNfVkVSU0lPTikudGFy
Lmd6Cj4gLVBZVEhPTl9CT1RPM19TSVRFID0gaHR0cHM6Ly9maWxlcy5weXRob25ob3N0ZWQub3Jn
L3BhY2thZ2VzL2YyL2MyLzkyODVjNzQ5Y2E0OWMyMTNhZDkwYWEyMzk4ODRkMGM1Y2JiZGM1OGYw
MmM0YzQ0YmNjNGEzYmY1OTAyMwo+ICtQWVRIT05fQk9UTzNfU0lURSA9IGh0dHBzOi8vZmlsZXMu
cHl0aG9uaG9zdGVkLm9yZy9wYWNrYWdlcy84MC85OS8zZDc5MTQ4NDYyYTExNjRmY2U0OGExZGYy
OWM1MjQxMjNjYWE5YjNmNTRhZWJlYTA4Y2U2NTMwOTQ0ODMKPiAgIFBZVEhPTl9CT1RPM19TRVRV
UF9UWVBFID0gc2V0dXB0b29scwo+ICAgUFlUSE9OX0JPVE8zX0xJQ0VOU0UgPSBBcGFjaGUtMi4w
Cj4gICBQWVRIT05fQk9UTzNfTElDRU5TRV9GSUxFUyA9IExJQ0VOU0UKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QK
YnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxt
YW4vbGlzdGluZm8vYnVpbGRyb290Cg==
