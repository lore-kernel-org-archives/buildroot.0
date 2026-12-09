Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEF3606A32F
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 16:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MKSGidyR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9171F80DF7;
	Wed,  9 Dec 2026 16:14:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y1i-94w2neYg; Wed,  9 Dec 2026 16:14:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 98AC7810B0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796832898;
	b=NcYPb4TxbTbQIdLePWOnAJhKD4VnSTE+DeUurqwGgQ1cntBLHHAbAnhyPD54e7p1mg/D
	 TIm+WYNdKeDTfPn03J3lymzXcpPJrIc0Sf2nweq7JKk0Hu/lAzkRR/oIK5ki9e9/hoaD4
	 uS9SzE0LWmEOjeKhb8/916w75X0Y6ljTXQXzjijfImeoj5Cg4a1NV6lIQ1jxr3go+VMzm
	 Uk8KSA/XOp98tEVgx+HS+W5RrJDmnIsgvMQ+lKq8c5z2CoPpxqDtyfKQyik7xB3MImjG+
	 LzU86nY/B5S6OdBaGmomNznKYiuTVmeKMRXCzKqeNzN1p/zE+rUgEXYzOn0blLRvoFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796832898;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=TO1hScpOAu1+luZE+oa35WyLdHIwvm2o1qQR7TxKZxE=;
	b=fNnCHexMEYTalylEgkgp9Rvkg5nHKhP0fAmcJeU7mp2OY8aPD6astj7r3EKkI9dg7rZT
	 pHIQ4zb0YJ/OtvVrD3Goq+kACXnqts0iw1lYTsZarhKa4qTs1gN8qSNSoSd/3xhcyjLNN
	 jd4bc7p4B47CWkphBsitOuWhWOEBRXxJaL3cSru5kHSBnltI0nNwwjvTle2g90yRAjgPR
	 geraJCm+mOUbuMKC2ylZAq7DY8AyD2mDucHOJf/CCoTxiXJk0I8QErJ3IfyJReECeBxWS
	 sBED8Dv8juTfAtFnTs2UF5NpMJ6Y8/fVM115hooXJcm8Dbf4LTcmCEYprrm/kdqMlbA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796832898;
	bh=TO1hScpOAu1+luZE+oa35WyLdHIwvm2o1qQR7TxKZxE=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=MKSGidyRSKTp+KIXiUbT/AGYn59kWLgtxKFW4IA0w4McW9g+EGQcqUFcxkrQY/tNy
	 l/a8iPSFUbJzpCVYBekTLSgidUpSABJjMpE9s5hH0pWdttbUHvVDpzHK7F32Qw++tU
	 pUpncgspikqonRn1FQD62licL1d4B46UDO6pn1DQT9Ldo5P1n97ti3OlJEkakrXPMJ
	 pcg0eH69U+s5uGW2MgnR0aKFFW4kUPbg2QKO9gQotlJf8VMDkK2lQS/npQXW9ICyvl
	 xMdcwTE+fxo7oceJVjoriF0Y5i5m9BjsvO2FIWkUf8DWJChPLeBY+XslUditUxOstz
	 BV8yAFGQFkOdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 98AC7810B0;
	Wed,  9 Dec 2026 16:14:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 54D6A9E2
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 16:14:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 51991810DD
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 16:14:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wvgyyfAeOAai for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 16:14:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0D45280DF7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0D45280DF7
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 16:14:54 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796832892; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:B12iKMEbBQ18zChFJxGVN4W/qRJx
 rnaBkS90bszDQPekyzJSl5c8Y3UWdQ9GP6btQQIAP8uCXWX2Oz5v/Ss8Yow60SzlUk4tsr+IPDb
 zcGipsSgj3Z8uT/bVQ84abc+zBHfFHvRzkBQiVUOTuQWyJbq5MGws58L66edxyLcB7khgCRSdOL
 n7xJID4fa+YN+SCv9jmfvy/MKqXT+9Puo9xlmbqhr7dzyfrj8VFO+d+lFeOQrp9yfKN7ZsUvzhk
 zPbDvql9s2Crp/VwywRVXEcteuK656L/vauhANzNpOPNATvdWwfBy0gp+/PZHg/wditTTURicUc
 ti/SP0a/a4sbvw==;
Message-Instance: m=1; h=sha256: XnRHSinFFj1nNrOFmLsI6ABp5UNMIF3ucmhZEjhMQ8I=:
 h1mcB99xgENrVY5SQY0BpC/Yd2Zu2BH3cdXbpFfOkvc=, sha512:
 mQRjfpJEnQDob4H/jO2bwSrmHGWz5qBoPfETctn6ImnSPEtahDeABZ0o/Rs81YR0w6aaOBepScWifqW5var03w==:
 KVOKBRgQtp8zDqqnW0kxYikM3Ar6TiyyYlE4dLtRFKVYJFcCiRAgqkDZIvSLt44A4P8JSgVayzpw1JHiEkNfRw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MStCY-1y13Yo0CgI-00WchE; Wed, 09
 Dec 2026 17:14:52 +0100
Message-ID: <7110ba6f-9124-44d9-8d67-8e9eca5baff6@gmx.de>
Date: Wed, 9 Dec 2026 17:14:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Seiderer <ps.report@gmx.net>, buildroot@buildroot.org
References: <20261206185545.368893-1-ps.report@gmx.net>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261206185545.368893-1-ps.report@gmx.net>
X-Provags-ID: V03:K1:b1+3EMtZ2wIEoqCoavf0dPT51rUmAV/taUbWwLpcKx6ez/R5wBQ
 O/KSFrycZ/WGYVktoGIiEf0AHZ9go0toBxAlwg/jQQncbyOmwVDrw0O8x8Ed+AoA0DaetQJ
 DgGxLUPTd9XjzdSC982qbXwp020OlUIV3arpqpz3ZrQxqhPbVhZzZpYNUzyG2axjRYXnVPe
 +VqzkDh608mgvRgFA43AQ==
UI-OutboundReport: notjunk:1;M01:P0:qIJ6jlLim6E=;wLg2zewAiPkKsjkshFvO8XB+jCn
 HxE5iVJTSVnlH6FvQ2NTOKkN2CueE92fjrZApQ8iVsQQTH/tDCEW3nJpxi75PU4ej32Gy6xK9
 880OCPXQA1tZLcTk0rzLvQUdXQezXaEUmu/xPO/c8OIc9FbOxlHveLo+tjA2ntPr15C0E2YJV
 nKqscwqDk3LchrHfoIDzwc4aa5+pKWh2jfgkPUJJeKMeGY7VRN/d0eqjFXFHm7zcUAeWEF8Z8
 ZtHwovg9j9jkP6+9nV3/fHqlDbnppBFCG/QmuUX+1RlE3PgJmQ8jNoBmZvJT9yun3kqoDu7tQ
 BlGXeaeN6bZXjx0VjGWpn8WFaIAckgfitaxVArWjwuJVdqID6esk+aHbSafvSoJujdIb086N6
 R4TJXDNhaDZP5zdUEarNFX8NWKZmr2bA1kfjD3go//ZoP0ruW9Bs+Ow7XKFq5w6DbT2zyVXe9
 ObkEVi4riRib5MP08X9qBxWNH8DCx3MqRujkNNYTxWSXjXOhEs18HpZ/tysjbz4O66RY55efm
 SJzoHsmk7Gy2wlto8V/5z/J/Vwcb13QEq13KA9sSz41OryzxiDB6URpQGZ1Y7UyhNIGvZSL/Q
 WSemyzcudcSSyY36yqg9h4vfNlXnTxszxowUiqpUnCB4iw1MrrlhgUL4Up4xY0a8wa+E9iGm1
 yN6KaFzaq9eafQxBL1edRZvRzBoAWT3eWAVhLzUvw1GOCPhypOIh7N3Lb2AX9GIDjcTD25lpI
 w6xebyDY4CJAnFlrSOgBsnWcXOE7k2KX4s85szvw1pGv39TrylDhiEoVJ3aLWurk8zEWgTLrn
 YomPeQT1C/j9BZ8bYOMXq+db60fLGu2Lx30ilU4HeNVyILPIuHhYAxVhDg108hJhVqFIpbUsM
 dkmhQspOg/E1sunbn2dF43m+lWknIYGXbo4Feexb4/XPRtGirX4Pk3nL7eolfflnAfTqe60np
 bobf/nWRo3T/rTrZJ8l6QG4OF6mhQhK3XCUldjhjFkNyl8t7tkPOyTlV9m2GzrVkw4sONbW5K
 k2epLe50LkrMU3eyn7lf2LsAOXi7YnOcBkiPrh5zXLeW83U2uPAvR+ngjuLdJaB6SQ1OXdkxj
 PatrcnDM3BuVgvxGkFYhx4151aRwr7IPbegK/ucCj3u/j23Hp/9h8R6zH0gOrzF8HcqS39QLt
 Xdyn2ezkP/hxWID7vMt/KWrlMeKtDanfBSZV+jfV9P3WxzJyHmb8/BazZ3oV+LJmKfBQn7eki
 Gl9ta6PG4zN6wiG4ju5RfieXadl27q3reB5qEZqfGP41Sl6dmeMx6AcCcE7lSPphbmfvrWgCj
 /usfyLug6fW//GbpXOp5ubXtef4Ej9dwAKlTnVFV96u6qVSgQ4Gqqn3121YvLE2JCidSE7+gv
 7K4fAWsBqnfoGN5Qk61BfHinCKJq1Kggq3PlAtQlib3Je1sVokfqfV4AkOIWJQ3DUU+JeHf3Q
 PuQ1YRlrl+1DdaSytxRdKaeD354cVvtfDMZNl6Hw20CoB41eVrXzvHPKDsyuyFeQi+oNuM330
 vJCsxz4lYXUpx9ky3KvKQqWa889omucOKuzy4OaoC15H/FT5R/AGCEr22w+tdOClcItRP+LjQ
 VBXZzVv/+9gzVxu3t+y0gyHj7LYcAQmCydlkyi41Qtru1JKZjbgRs9MPCEevrqaJ/EkH8E1qs
 wNo6r9u+w1cpaEvCcj6fHsGb4Ycu7COWuskGW+RrVlqv6gvKHUOBrczlZfrxbo4GLNvN9S/Ye
 /7RruJVU2scCX03tDWf6nJjtByvg/5AW3DfLQfkJZyCbBX6/QBuaNIM+l37bTrapRxHibfxGs
 dUPRKi9/rpf5xmS1NMesNXy04R8IVWMFAXJX4PIXcWIoLitSHfwBzWBWlkWH31c9/5AmHX7Oc
 oK3o+h2bXFaKBJl5J/rOfxzsZOzjVXeKvq+++LnnkugKy/N69Z3U0jEeNZ9YN2iodVHwfZss2
 LGfE58TccC27F8nQ9I7AJ9GUh/XklgoiOHTmQfAzpwcg15XaenpXmH+ToidKMTgjvtO9u3jrY
 mIcOC49PZ9ow9rEn0Dt5b4QelOd/aPZSHYXugKkD5Yf0vY3GKU/2KcN+nclcrgVFVTCyDqrhw
 6Wt+p/KnzJ1g5LXNLPWv9EC6HOWTk3Ac9Wz+UstFXdP39fKsw/57JrLdCYud8uVf77mTq9A0u
 lhnQQfIjhofh6SkClojAd1/yYVXWTgrYcxXMZys7ycaUA7yzWKO2GTSRGvqUi4Rsq1k/D9kg6
 LR9YWiQy1Qds9In9RldZqh2msyKWClmAmFFSn+t+E3/QNxa5FH2HXwz37pzB6BZiCPwAqN63x
 IQN0ETM6oZgP7NiwwytL/Y6tTb4khFdzh8DjaGT9o+4KfnJXKkISRjqtR7HcoOBVn5vjOsEmN
 R9r9NX/p6pwVHmetaL1Ly6e039MCJSYorFcTmgkggmAfW1LNo2nQFOOOo5SUeAd7kTGgSEKGR
 /um/KE/t032QBqriOhLq0slywjJld0D4n7Q09DdLspkrEGb3VpQsUQSN/KKaaC6zzirnV0DN+
 PHfdyXLoac/sScpy6qcL6FvHMiQNRqpzN5SElmAOFbAZkaY4909j5pDXlmh9cDSGsAV6FUZdm
 xYThyjuq/RtkGmHWAYVX+jcibw5ca1BZFRN2GzXOZZNFTW1gSGKdnrgd0MsvR85ilGYK0jVEt
 WpSlcYcV36emFlpRSiMd/fbGK3ZvheE47sPwdC4lWokXfPM18kj3VwaGr04+GY5Jizrx5Tp9i
 an+3f20Ee74ZosR9XaLeIkIIy8OEcD3E3id9XmuimHVBzDGaWdHbt3y70j60g1dEhh+h5H38H
 A8p8u20GYP3oR3HMztRLdIDGnH/EwMu4TeW4L9hByEkJxe4a3z05fQjM5Yf8GImX1O17VV1Mv
 aNM6hgnFXWm1GwLba6lAYWj9NEVMWrZ53VGialeERDi1CN5xiM2WADwG2VcjSxYMt91ga1HRY
 rkSV0YwKZnf+ECwPhA0C3Pye/FEwHTOEpto2zM4NMTPjw2GqO4LKxjdzEDAZHjx3SZV5rw6/C
 wFu2rgj0BV7R4hMb//PO2KGsKYTtKPbv0Mhsp+HjpOZC/qOnl/OmBrsAOLKm90PD5O9jt3xbv
 JTEqLYluZ7nE0pQ9A55gAcYEvnGaw85mMZfZxwEgVenyxcG/VMe+LbMb65kivSe965grlej/i
 WfoAQQkah3+Ah7ggM2v3qdxagc8FX5VR6yOWGHmoeqUvmcthZuz2AtKMT3mm4459w8dJ2P1RR
 04icL3DD6tJ1jee5KM5vEyxq8rxeOvKgsfs5qK27bLa75P5Fnc5/eS4mcf2zw+rSDD0/2WR57
 0PDUHr6qJSpsUiFj9jPaiadiLMb4HbJxpLOaBtaFLtuapC0IZL/91TM5sZApdJiRPREwL1kfd
 7hpKlj7KMEByJiYrPMoqjlc0vRMYHKtjWisgiJXPW4fZOlXR6arKGBWnmWDfcdlSRvTALkPsC
 seFOVTy3tXqVjU12LNlSzh7TNIdshXTG3k4pV0BVOQDfdEhLw07Qxbeu1tnGLF++quRq8U8q9
 abfsRnVKlPY+bhyYz3cKZAIdFViNK/JAtL982skDXMghYHpGTNcq8FGYjbUiEWb/9aAu5Maam
 H979iEA6BVNetr2fyfMM/gQd07mlEALLnZHq2ZuR/liMRvqm6o0wso2U3oq14n04AWbJVTC9j
 V2QlzG7Vcr7awd91CFACOhHqpWB2ukT4WBBLeVdHovUesdGHOy7oIwyrP3obioC8Sif6oDesD
 FU7fynRcSWwnfllX+z+N08LlaKW1rx5P34BqQ5Uuvp4Ayqahoylaq+zlAxxQ/QGgaVHlUxgFi
 BPs1gj3xHjIQKvzn7KCbhCa+3w3tEHZC+JBzvu3oYqdc2CCMFvO9xAOWuo64imP+MeLOvIqyL
 RYLuu6CT0Y4+v9DlGuowMjs94RsbvkrkbS1xlv0i5/nJYgglqPSGhTRktBKV11L/cuFMjgTrU
 aPftprgYOsx5mB4CM9Yx/2EmSn+Qu4mgxD63EhubhVCAnPxYu981fLnxXLWG7baXyIi+g5C82
 qbSjJvnojbZIhKWFL9OV/RuDehZVIXc4UCxoog2jkrG0xmhGj5Pky9LTU2SflsYVWrRW0FtsY
 Butl1XFfz4EE+EEbMPY9rORBE3R2UeBjMhw6qOJeiOYB3uJMo/AqgbkvMPsQU6QTSxRr3ARbw
 ucCIiiwbYUl9ThGaUV70T7cYOLYqSc4tv4L77kioh9zmV2CbvQ+4YoSVzlGIhO8TjQyjtxlAI
 MlYX3c0WDQowAGelbj0QgSxwtGqwE81N0ZxEc+hfF9JoXdgEzTBKOuJBk9VyrUJPSSO0QgTkJ
 qAwskd8TkIrfA6kCMCozCgqnH2JWA8H3Sr+CevD9UKz8NOBVvPjWRTVidIIynt7et4xxj79RP
 D13kDUG9I++IJjJX0J1wXoQcZ5S0jc5LYJqWg1tVOpQ6ntWvvf0pYKLUsZ1BSKHxv/TIeTZI5
 i74J4xb3g5KFjb5fY+5VMl982RDUDNnsKq4dIuakyZhPbyMSaMtfql8WR4Q6iWDMvcrmsTrud
 qAxbiI6kZkB3D+1qmUSWJwNmpWxy7pPmEKNOt2BO9nvvG5ZcpL5xDN0URUzv5yapT+7oBj22n
 fxGmEjF01IpbDvzcfV4/XxJu/b4NB7WUMa1bbV2VLD9qU2gVXyEbR/+NN7GKxTuawBL79wyCF
 AhFwclvik0oijIRRbSAQNSbxy/x6NoqiWpwo9EU9CDKeXhHDCEBpITXF+sEgfHVc5Pu1XA3ra
 teESPB47E5vIZtZPsgRCj735EHm2EtzcEypvxHlwPlOJ7DzRb0JBUbCbjbbYIyIF0ty1Cj6xO
 C/l4BqUFfG7YmuM+Y8trPV080egNrPjhXlf57tn+7iK+8v+Q2wnRULQSAauWI8feJs0LsDvJM
 FRDpp1HyFT2P/l2LlzUvJNcWRBk/Xu7tup287Roy9npYOjeoOtu/JQUhmkE442hm/LIxFUQXl
 HCcxoms1CW8jpPbB8hoO8qpr0oequvWkzaWNKaZsfHVgGdqhrcchfv9sNZFBO1TS62Z5j4kGm
 Lio0O8VwvhocExGsZVctym0k+dxVtJ9e/BUtFugjz72dahVq+ndNeuO43Q1Reiz2s3wdcsCBb
 qk7TabR+9f3sh/qQPCfWr9toQBPX0q+zF9eLkzZ+o57o4urmkXqiZp8koyrrlFPmLLL5QFWjS
 1uHeRbLjgqSUufZ0RrzhfGRglr43AeuN7LmchbKX3gpZgcizW59/9XUuFB99ib/CGVFpYjRob
 x87osHfVFciJzzxg7NmG/yXQgvvUOqSSV2uZBjqJv1nzQhggItSXUjIax5qXYwW/jLpQFuO3U
 e1BeVH5o8uPtJv6bbC53xaGtdmMDpZChBe/G6vU3zCNGXj3+NKffDBAcsQALuSrzO40lwsP3a
 hx2QHiGw8DAYVVIjbBGpEyKTlMDQVoKN7/gv75QDfDgUGNj+IijJKCLcKtn+bhY9+kY8onicA
 0MueMD68zAdn72XnDyOzir8mbQUNG8tCSa0utEwgPta5zrkyUe3nJYOG09KuCnZMiORpWJc9T
 2ygYpKcEx63/AbL/12u463CGca+e9kv3mpBC2+7+PBJVAwEOUSPDBtFPJb4bR/vXbaeV2EzIh
 8fRmOMDdY2LWtN8pojmrvklzwlaND4VBLGiFYSDilXMiGhVt110KCT5yoa39J5mYfbnfA/pCR
 IFXiK4WKASQeXFA4rRu2yqN9M21BmzmE2Oze960/9XB9ppLWkFtqyADzoIOlWrUM/CIW7PSxQ
 3zQ1rAkqu0oAcl4OEuN7ro0A+UIMND3LdWblod/C1zpteOwaUs3uEFsZtQ/pfU9t3OLMu9wd8
 R7UEs9pHKduY//vTbMuF9uBlbYlbNeXKuHP7In/QrhQ+Ey4A8ISKQxyY0is9Zb6D92AVj304y
 z1cwGp3Na7JATkUTfn6i5e7KmqYNXZLqqEdwJDXF/S9SME97dDv1SXJpvojU5yhVwh4pOTU7Z
 Io69R4spm6MKzBWNz7qrFH1BjgX4zBRxZj78M6sWLvfWbx1z0kERctzt+Prcgz12fLUr4FPQE
 PzMvsM9vubi9LozpdpcdInTG/l/THkF6D1S8qoDapL2Owrfylg+bqv0HrOjDi1wWLFqTbIEZz
 Her9wksVJ7joyvn3I2QmWUqri4mcxcT6E7RR6n4/zutOLsITvrvS7PyC+l0UqpAUsXvWaavlc
 2V9UeQ4hMDo+1FHUdY3TOKYIkZyRKr3eYCZ96WRjrPO2YkvLKqzEXlPZXOMgyypZFs26tNgK/
 X67V9MkwrG5QzRu9yb8OFl4yBP8Os8J614qBIw0zBJfDsb5HmxB1EuOZpQYUR/U13eRAKjGhq
 CLw0AWB9H1rGmsuBs+YwG8OtXAveNZPGb7o5MASAZuBPNtUSFsmK3Z75xh69p2dkzJI2X618D
 43RjueO26Q9eLbDqqT+ECh0sNE5HpAFCsrpQokSQfL7y8WLzzDb4KlD/bKJVmxt+h5MRBh1rB
 Ynmask7Yx7Gd/tvgocy7nb3tIUeu0tYU5V3/RVX9PeV5PYVk1najRoTcfhhYadgG99dCSrqGY
 noJMSeQCtt1+tMP3ewW4nZGf+g5WzwM9RgSvkG4wp7LoPnInJPgnYwv/bpNSCqvVciYvXfLSc
 TpBimGeSBCoQ0hHDwdVwYSnNuoQYNOPgOcevh1EQMPynSFaMaT/UqwFc+zcPTpgrKHTfd3x9X
 lcZQAhuHDHKav5prLpcYY5GmE+mD4NpxFVaqb9LPV5AQbs9KO7TVe0Ay5gxqRjytla+JPNIxM
 txpckuPQx1zNit2pKiGHp7T9Ky7LkosvCXZXKv2TkXccqRrjvNbJM10Y7vV5X+tnV7vBpfP8c
 mccq0DOi5GnoM6G3Qp3qnzqEnVgbQMcmUXgJ1rzC+wKpt2MdoRSNOBiMIYLRO2UVK7aWUmWIQ
 lybxXjkIk1gVP+Ps8iNTBRcz3pbEqJnTAfFbKuM1rDbchcIsZ6jYh6TbWkagQ9bwnNE6k/oYO
 gQ66DSwFTRpKsuUGmyjmVcidGzQYc5AL7CFbUPAzsMJBO3pZcX55av1uslX2yFYUvtmPV5JSy
 NVfGsFKoO2+s+fxxnbJjTdOYV8fIWR6e33SX9QWswHD6b7usAPzlDwVVktLzz9GH+WjpAuUdh
 rBUyN5fFbaQfi5EG0b1lH3Z6DD5hY1PwYyiabgLAbddnOKO0wWS6O89hYs7cH/HJq5xyYPKk4
 tZzmGCjvkvC+NiJBaUe9KrjltMqT+Q+V97zVB9b459dfN+WXN0cr3QhPTkvjyR8W0c9JVgvua
 H3WlWgNdmfoPbyKHyfPgsf4LIWYu0mlw5rNncu0TYNpfTErUha88l9V7peuy1kAqeeA=
Subject: Re: [Buildroot] [PATCH v1] package/libpcap: bump version to 1.11.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 06.12.26 um 19:55 schrieb Peter Seiderer via buildroot:
> - bump version to 1.11.1 (for details see [1])
> 
> [1] https://github.com/the-tcpdump-group/libpcap/blob/libpcap-1.11.1/CHANGES
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>

Applied to master, thank you!

> ---
>   package/libpcap/libpcap.hash | 4 ++--
>   package/libpcap/libpcap.mk   | 2 +-
>   2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/libpcap/libpcap.hash b/package/libpcap/libpcap.hash
> index 37d2a7553e..2f3c75977c 100644
> --- a/package/libpcap/libpcap.hash
> +++ b/package/libpcap/libpcap.hash
> @@ -1,6 +1,6 @@
>   # Locally calculated after checking pgp signature
> -# https://www.tcpdump.org/release/libpcap-1.11.0.tar.gz.sig
> -sha256  596389bc8560ea027dff9db8aaf6c173d992366d9aef4baf5d7c6d180b4d49ad  libpcap-1.11.0.tar.gz
> +# https://www.tcpdump.org/release/libpcap-1.11.1.tar.gz.sig
> +sha256  7985b1d20ff82c1e384115038046e0b15034648c6f45c92e08601d4ee1b369ed  libpcap-1.11.1.tar.gz
>   
>   # Hash for license file:
>   sha256  8a54594d257e14a5260ac770f1633516cb51e3fc28c40136ce2697014eda7afd  LICENSE
> diff --git a/package/libpcap/libpcap.mk b/package/libpcap/libpcap.mk
> index 615ec9e251..b452d7a562 100644
> --- a/package/libpcap/libpcap.mk
> +++ b/package/libpcap/libpcap.mk
> @@ -4,7 +4,7 @@
>   #
>   ################################################################################
>   
> -LIBPCAP_VERSION = 1.11.0
> +LIBPCAP_VERSION = 1.11.1
>   LIBPCAP_SITE = https://www.tcpdump.org/release
>   LIBPCAP_LICENSE = BSD-3-Clause
>   LIBPCAP_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
