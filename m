Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5502C606A335
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jJ40dUJW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7N9rLp7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2C492605D1;
	Tue, 29 Dec 2026 16:08:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iIFWfcOTuzWN; Tue, 29 Dec 2026 16:08:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 36A1260663
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798560512;
	b=o18ui3XZPfiROg5HaduJuhZO3uqJS6kA657rYmx8zmJRhRfLJ3256lCjVTHuDcgYPikF
	 suptmWWck+P+JP9U8InnyO1Gkg1EJReRk5Au+Bas/QmN+0vEqioo/K3Y5zIgEA6/qfHG9
	 7P5g970CuCsSGeopXDU+MsQ/sZms61Lq9yYG/q0T9n5NsU2Eb4HbVmjfTcIsDnLlpHbI0
	 LYboaVVZmhrSpOc65h0POXZaUdV03XQSzMZxpqr+Hg7DZ8rDvEfse2i6IlGnho5PeJtza
	 jQzdDjhBjfJSSI5MuXUjqLlzzMR6zI6UqTPWY8eankzdSXggTM7pcX+Q7S9u9LGMKVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798560512;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=fpCXuxYZ5/ip6wzr6tX15LFPe6qGgeINQ9/0lsJRgPk=;
	b=Lsl3QFJSSZl0miunDJKS/Ht5+7kDLpm3JQdGQ8yb+dkPq+95SHEzdImlRpS4WklNoyHh
	 ScFFN88P974fjkMG6BXdtZ2nCkZoynLS4Wz5bbPeKYy41B9pISaO12aOHZjKIFSeX8kvD
	 9cqkeWBWjUG+x9XqwFDy9ZMdOnqNa6HlQ5Ldx6hF26p9hX2lRxNwbKP4p0YRvSJsqiuJc
	 Fd8cxMYEzN5p1T+VQjAx3nUtljc5uwNkr+9VvcmJRRX0AEckLxpHelbzXRTtWdFms0+Ql
	 Ek6WOcmIJjBBjInEKulf6nj6eGFhuk9yNE+VpiA8ikFZW3yTjKhs4c770W2PqvC3urA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798560512;
	bh=fpCXuxYZ5/ip6wzr6tX15LFPe6qGgeINQ9/0lsJRgPk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=jJ40dUJWpoLmEEKpP1iEIUmu3pGB/tardzT1QybYZV813wm/WjiYbLEewPGgCjIcI
	 S7cHrts9Gw+Rx8t1OSJdcpsK2VsLs6/lsdPKdcKRKchTA7BBVfkARU1mpuOUJjYqkq
	 hO7dIzpnZEnN4UV9b62ViMkJgsobaF5mhCIOkv4KCj2RslD7j+YjrWTrawUbwm4+dd
	 aKMQHXtrpVZbkCKubnc34BOw2rXLuwhckKrafp1IEb6pPbR/M+fgv8PRs1tczs/QOU
	 oPff4R/qkxyFwTVMKztLsTy+JZ4qcdjqMRMqI2V15Vixbi+QoG9xSteEd2fyWPe2Kt
	 GOw+ZS8/r9gGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36A1260663;
	Tue, 29 Dec 2026 16:08:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 601A643
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:08:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 51C2780DA7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:08:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gZbWP2Tr2yZW for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:08:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 306DA80D9F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Y7N9rLp7
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 306DA80D9F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:08:27 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4f13c94e364so2888289f8f.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 08:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798560506; x=1799165306; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=g9eMIoXH/0mzKa11o0S79JnaWzyNUvHAlzs0BzZpFe0=;
 b=Y7N9rLp7GL/YqeDTbubgt5qXCoYtpiUTf55/4rWD29E65LL1aw9RmFmt1nHEsYXDXg
 zJJHdKKrwdA8QYAosK4fTAbxVI6/Fo3nSAKc6s915YcgDzWlduoxFJy3p4hz0sPKKH0l
 PCxNAAXdTkDEA5FAr8Dgf4bSa1anZeSJTC+PPclnxvYnGmxxe+pfFG8y5KCP5p5fr37y
 NknCb8qDg4+Fc9YshE+TvDCKWkGzb19OoYssWuvOyBLRXhZ1XH4hnw3V4iZk0H2TtjyS
 atGCF5XSfDGXvfWUAQPehqGSOm30FkiDgH2w8V1FgCc5bj0CLrcVepPReysBQaLLL5ZI
 TWCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798560506; x=1799165306;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g9eMIoXH/0mzKa11o0S79JnaWzyNUvHAlzs0BzZpFe0=;
 b=q80dkAv1mTujguYjEJZ3UkS8LeMr2tuOBy7TMELqaQuqPOvTI4HCYQ8WLyBlHur+RN
 /4FcXG1TOwhEw+f4DeMG1cMPXWPTr+LczfH9numoN8IyTOUhtpJU4hccjxaFg7JKHZep
 GJ81G9mmdl2i4i6l/DtUi2hmZ8YIQ1Ahk5hj74sarGhPg9Kzo0E7Sx73ixosE2ZVBJPr
 M/bHwB1cKWFCidb2Lupt58qjn3P/IIHIllnz5Sk+82nppjU/AjvBbeS5hVPFBHEARhRM
 +LbX8ImFm6YDZQNRlkJdtjG2C2FKO0RH152IaHpXKwgYpZxqm/EQUPbUUN9PHyePqs8f
 pBbw==
X-Gm-Message-State: AB4q+uGF7uTBFd6uTb73SC3DbUv/vjwb0jjmHG186yRMdp0JuKmSJETg
 oyHk21QJbPRFHiet8oJ0De1ORDspLCfkegfJ/P5zALPStyqMxD1bAP8QOuH7lyXM
X-Gm-Gg: AZFdTZfMNuQDJAH7nkVK3xgs0PIyDriCDw1BfMDK55ii98VSDUj9Ch+auDCWjFRH0lE
 IQwgBw0JkhZNQ/ohjGOSmPK3B/bFBdnFW7qntgCLon/MRudRZ37Axjijrq0SLvknZ94lRMHDUYN
 YkKbLh98TEWtUibb7Jb+LVEhKxO/ehb5gwyw52Vcs9WtP5wIBJrp8COsSMUbXedIjb4G03yeUTg
 jxoxtysxGfvuCkDJN/CczbV8pm5H0xlygXofNxA9D3OjCRPcfDnPRjihlUlRsyvCyctDboVHOH1
 vW7n6BcjlFZizZ5cZCtILiSVCe8hbXJxTs9k6Cg8jqSuAhrJ9djZm5sCe/V7cc56Noqpio1D58Q
 7hInRXfPi/ck4y+o6UWJmcjg/MchX5mJlh6A3P81s3EyeCd3Qo2VMmhIamW/qLwrV8F+X1EaWjD
 1fdrQo/ZmSKIAO+dY77irRwOs0rHhV9CXXxnAMtA+PFQK/XOR8vPQzb4TEXBX/XMja04e3NL3rK
 To4gZVkdoqcL+2cslKJaw6aseZfmuxY6It9aH0fRm8s0W7zKlb2fSPbko/Qcg2oDkIF/eW31JdU
 Q6ORRXkXqcef1UaNBSoU4t6F7SGmmxpVcqeBsKwgwpC+0/Kcut1Z6Z0TfzrajNeJltcD0BJl
X-Received: by 2002:a05:6000:288c:b0:4f1:5aa3:fa82 with SMTP id
 ffacd0b85a97d-4f15aa3fc28mr21087075f8f.7.1798560505626; 
 Tue, 29 Dec 2026 08:08:25 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f01653ea71sm48239484f8f.13.2026.12.29.08.08.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:08:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 17:08:23 +0100
Message-ID: <20261229160823.1170167-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <xxphlblukou5lkvmaskvh5ojthysbluh7shjhw6fyjd4csqnna@oyjufu7hs4wm>
References: <xxphlblukou5lkvmaskvh5ojthysbluh7shjhw6fyjd4csqnna@oyjufu7hs4wm>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3] package/libcurl: use certificate bundle
 conditionally
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: =?UTF-8?q?Ignacy=20Gaw=C4=99dzki?=
 <ignacy.gawedzki@green-communications.fr>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogSWduYWN5IEdhd8SZZHpraSA8aWduYWN5Lmdhd2VkemtpQGdyZWVuLWNvbW11bmljYXRp
b25zLmZyPgoKQ29uZmlndXJlIHdpdGggLS13aXRoLWNhLWJ1bmRsZSBvcHRpb24gb25seSBpZiBw
YWNrYWdlIGNhLWNlcnRpZmljYXRlcwppcyBzZWxlY3RlZCwgb3RoZXJ3aXNlIGN1cmwgd2lsbCBm
YWlsIGNvbm5lY3Rpbmcgd2l0aCBIVFRQUywgc2luY2UgdGhlCnNwZWNpZmllZCAvZXRjL3NzbC9j
ZXJ0cy9jYS1jZXJ0aWZpY2F0ZXMuY3J0IGZpbGUgZG9lcyBub3QgZXhpc3QuCgpBIHN5c3RlbSB0
aGF0IGhhcyBpdHMgb3duIGJ1bmRsZSBhdCB0aGF0IHBhdGgsIHdpdGhvdXQgdGhlCmNhLWNlcnRp
ZmljYXRlcyBwYWNrYWdlLCBtdXN0IG5vdyBzZXQgaXQgd2l0aCAtLWNhY2VydCBvcgpDVVJMX0NB
X0JVTkRMRS4KCkZpeGVzOiA1YTYzZWUzYzA5ICgicGFja2FnZS9saWJjdXJsOiBhbHNvIHNwZWNp
ZnkgdGhlIENBIGJ1bmRsZSBsb2NhdGlvbiIpCgpTaWduZWQtb2ZmLWJ5OiBJZ25hY3kgR2F3xJlk
emtpIDxpZ25hY3kuZ2F3ZWR6a2lAZ3JlZW4tY29tbXVuaWNhdGlvbnMuZnI+ClJldmlld2VkLWJ5
OiBHaXVsaW8gQmVuZXR0aSA8Z2l1bGlvLmJlbmV0dGlAYmVuZXR0aWVuZ2luZWVyaW5nLmNvbT4K
VGVzdGVkLWJ5OiBHaXVsaW8gQmVuZXR0aSA8Z2l1bGlvLmJlbmV0dGlAYmVuZXR0aWVuZ2luZWVy
aW5nLmNvbT4KQ28tZGV2ZWxvcGVkLWJ5OiBBbmdlbG8gQ29tcGFnbnVjY2kgPGFuZ2Vsby5jb21w
YWdudWNjaUBnbWFpbC5jb20+ClNpZ25lZC1vZmYtYnk6IEFuZ2VsbyBDb21wYWdudWNjaSA8YW5n
ZWxvLmNvbXBhZ251Y2NpQGdtYWlsLmNvbT4KLS0tCkNoYW5nZXMgdjIgLT4gdjM6CiAgLSBSZWJh
c2VkIG9uIG1hc3RlcgogIC0gUGFzcyAtLXdpdGhvdXQtY2EtYnVuZGxlIHdoZW4gY2EtY2VydGlm
aWNhdGVzIGlzIG5vdCBzZWxlY3RlZAogICAgW0dpdWxpbyBCZW5ldHRpXQogIC0gQ29tbWl0IG1l
c3NhZ2U6IGxvd2VyY2FzZSB0aXRsZSwgYWRkIHRoZSBGaXhlczogbGluZSBhbmQgYSBub3RlIGZv
cgogICAgc3lzdGVtcyB3aXRoIHRoZWlyIG93biBidW5kbGUgW0dpdWxpbyBCZW5ldHRpXQoKU3Vw
ZXJzZWRlZDogaHR0cHM6Ly9wYXRjaHdvcmsuYnVpbGRyb290Lm9yZy9wcm9qZWN0L2J1aWxkcm9v
dC9wYXRjaC94eHBobGJsdWtvdTVsa3ZtYXNrdmg1b2p0aHlzYmx1aDdzaGpodzZmeWpkNGNzcW5u
YUBveWp1ZnU3aHM0d20vCgogcGFja2FnZS9saWJjdXJsL2xpYmN1cmwubWsgfCA4ICsrKysrKy0t
CiAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAt
LWdpdCBhL3BhY2thZ2UvbGliY3VybC9saWJjdXJsLm1rIGIvcGFja2FnZS9saWJjdXJsL2xpYmN1
cmwubWsKaW5kZXggZmFkODNmMDM1Yi4uZTBhM2Q2MDYyMSAxMDA2NDQKLS0tIGEvcGFja2FnZS9s
aWJjdXJsL2xpYmN1cmwubWsKKysrIGIvcGFja2FnZS9saWJjdXJsL2xpYmN1cmwubWsKQEAgLTU3
LDggKzU3LDEyIEBAIGVuZGlmCiBpZmVxICgkKEJSMl9QQUNLQUdFX0xJQkNVUkxfT1BFTlNTTCks
eSkKIExJQkNVUkxfREVQRU5ERU5DSUVTICs9IG9wZW5zc2wKIExJQkNVUkxfQ09ORl9PUFRTICs9
IC0td2l0aC1vcGVuc3NsPSQoU1RBR0lOR19ESVIpL3VzciBcCi0JLS13aXRoLWNhLXBhdGg9L2V0
Yy9zc2wvY2VydHMgXAotCS0td2l0aC1jYS1idW5kbGU9L2V0Yy9zc2wvY2VydHMvY2EtY2VydGlm
aWNhdGVzLmNydAorCS0td2l0aC1jYS1wYXRoPS9ldGMvc3NsL2NlcnRzCitpZmVxICgkKEJSMl9Q
QUNLQUdFX0NBX0NFUlRJRklDQVRFUykseSkKK0xJQkNVUkxfQ09ORl9PUFRTICs9IC0td2l0aC1j
YS1idW5kbGU9L2V0Yy9zc2wvY2VydHMvY2EtY2VydGlmaWNhdGVzLmNydAorZWxzZQorTElCQ1VS
TF9DT05GX09QVFMgKz0gLS13aXRob3V0LWNhLWJ1bmRsZQorZW5kaWYKIGVsc2UKIExJQkNVUkxf
Q09ORl9PUFRTICs9IC0td2l0aG91dC1vcGVuc3NsCiBlbmRpZgotLSAKMi41My4wCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGlu
ZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
